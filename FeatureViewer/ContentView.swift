import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var openFiles: [ViewedFile] = []
    @State private var selectedFileID: ViewedFile.ID?

    var body: some View {
        Group {
            if openFiles.isEmpty {
                DropZoneView { urls in
                    addFiles(urls)
                }
            } else {
                TabView(selection: $selectedFileID) {
                    ForEach(openFiles) { file in
                        FileRendererView(file: file)
                            .tabItem {
                                Label(file.url.lastPathComponent, systemImage: file.isFeatureFile ? "doc.text" : "doc.richtext")
                            }
                            .tag(file.id as ViewedFile.ID?)
                    }
                }
                .overlay(alignment: .topTrailing) {
                    HStack(spacing: 8) {
                        Button(action: openFileDialog) {
                            Image(systemName: "plus")
                        }
                        .buttonStyle(.bordered)
                        .help("Open another file")

                        if let selectedFileID, openFiles.count > 1 {
                            Button(action: {
                                closeFile(id: selectedFileID)
                            }) {
                                Image(systemName: "xmark")
                            }
                            .buttonStyle(.bordered)
                            .help("Close current tab")
                        }
                    }
                    .padding(8)
                }
                .onDrop(of: [.fileURL], isTargeted: nil) { providers in
                    handleDrop(providers: providers)
                    return true
                }
            }
        }
        .frame(minWidth: 700, minHeight: 500)
        .onReceive(NotificationCenter.default.publisher(for: .openFile)) { _ in
            openFileDialog()
        }
        .onReceive(NotificationCenter.default.publisher(for: .openFileURL)) { notification in
            if let url = notification.object as? URL {
                addFiles([url])
            }
        }
    }

    private func openFileDialog() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        panel.allowedContentTypes = [
            UTType(filenameExtension: "feature") ?? .plainText,
            UTType(filenameExtension: "md") ?? .plainText,
            UTType(filenameExtension: "markdown") ?? .plainText,
        ]
        if panel.runModal() == .OK {
            addFiles(panel.urls)
        }
    }

    private func addFiles(_ urls: [URL]) {
        for url in urls {
            let ext = url.pathExtension.lowercased()
            guard ext == "feature" || ext == "md" || ext == "markdown" else { continue }
            if !openFiles.contains(where: { $0.url == url }) {
                let file = ViewedFile(url: url)
                openFiles.append(file)
                selectedFileID = file.id
            } else {
                selectedFileID = openFiles.first(where: { $0.url == url })?.id
            }
        }
    }

    private func closeFile(id: ViewedFile.ID) {
        openFiles.removeAll { $0.id == id }
        selectedFileID = openFiles.last?.id
    }

    private func handleDrop(providers: [NSItemProvider]) {
        for provider in providers {
            provider.loadItem(forTypeIdentifier: "public.file-url", options: nil) { item, _ in
                guard let data = item as? Data,
                      let url = URL(dataRepresentation: data, relativeTo: nil) else { return }
                DispatchQueue.main.async {
                    addFiles([url])
                }
            }
        }
    }
}

struct ViewedFile: Identifiable, Equatable {
    let id = UUID()
    let url: URL

    var isFeatureFile: Bool {
        url.pathExtension.lowercased() == "feature"
    }

    static func == (lhs: ViewedFile, rhs: ViewedFile) -> Bool {
        lhs.id == rhs.id
    }
}
