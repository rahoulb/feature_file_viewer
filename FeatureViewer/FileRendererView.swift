import SwiftUI
import WebKit

struct FileRendererView: NSViewRepresentable {
    let file: ViewedFile

    func makeCoordinator() -> Coordinator {
        Coordinator(file: file)
    }

    func makeNSView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.preferences.setValue(true, forKey: "developerExtrasEnabled")
        config.setURLSchemeHandler(context.coordinator, forURLScheme: "localfile")
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.setValue(false, forKey: "drawsBackground")
        context.coordinator.loadContent(into: webView)
        return webView
    }

    func updateNSView(_ webView: WKWebView, context: Context) {
        // Only reload if the file changed
        if context.coordinator.file.url != file.url {
            context.coordinator.file = file
            context.coordinator.loadContent(into: webView)
        }
    }

    class Coordinator: NSObject, WKURLSchemeHandler {
        var file: ViewedFile
        var baseDir: URL

        init(file: ViewedFile) {
            self.file = file
            self.baseDir = file.url.deletingLastPathComponent()
        }

        func loadContent(into webView: WKWebView) {
            baseDir = file.url.deletingLastPathComponent()
            guard let content = try? String(contentsOf: file.url, encoding: .utf8) else { return }

            let html: String
            if file.isFeatureFile {
                html = GherkinRenderer.render(content, title: file.url.lastPathComponent)
            } else {
                html = MarkdownRenderer.render(content, title: file.url.lastPathComponent)
            }

            webView.loadHTMLString(html, baseURL: URL(string: "localfile://content/")!)
        }

        // MARK: - WKURLSchemeHandler

        func webView(_ webView: WKWebView, start urlSchemeTask: any WKURLSchemeTask) {
            guard let url = urlSchemeTask.request.url else {
                urlSchemeTask.didFailWithError(URLError(.badURL))
                return
            }

            // Extract the relative path from the URL (e.g. localfile://content/001.png -> 001.png)
            let path = url.path.hasPrefix("/") ? String(url.path.dropFirst()) : url.path

            let fileURL = baseDir.appendingPathComponent(path)

            guard FileManager.default.fileExists(atPath: fileURL.path),
                  let data = try? Data(contentsOf: fileURL) else {
                urlSchemeTask.didFailWithError(URLError(.fileDoesNotExist))
                return
            }

            let mimeType = mimeTypeForExtension(fileURL.pathExtension)
            let response = URLResponse(url: url, mimeType: mimeType, expectedContentLength: data.count, textEncodingName: nil)
            urlSchemeTask.didReceive(response)
            urlSchemeTask.didReceive(data)
            urlSchemeTask.didFinish()
        }

        func webView(_ webView: WKWebView, stop urlSchemeTask: any WKURLSchemeTask) {
        }

        private func mimeTypeForExtension(_ ext: String) -> String {
            switch ext.lowercased() {
            case "png": return "image/png"
            case "jpg", "jpeg": return "image/jpeg"
            case "gif": return "image/gif"
            case "svg": return "image/svg+xml"
            case "webp": return "image/webp"
            case "pdf": return "application/pdf"
            case "html", "htm": return "text/html"
            case "css": return "text/css"
            case "js": return "text/javascript"
            default: return "application/octet-stream"
            }
        }
    }
}
