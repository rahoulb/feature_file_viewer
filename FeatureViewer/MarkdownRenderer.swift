import Foundation

struct MarkdownRenderer {
    static func render(_ content: String, title: String) -> String {
        let bodyHTML = convertMarkdownToHTML(content)
        return wrapHTML(body: bodyHTML, title: title)
    }

    private static func convertMarkdownToHTML(_ markdown: String) -> String {
        let lines = markdown.components(separatedBy: "\n")
        var html = ""
        var inCodeBlock = false
        var codeBlockContent = ""
        var codeBlockLang = ""
        var inList = false
        var listType = ""
        var inBlockquote = false

        for line in lines {
            let trimmed = line.trimmingCharacters(in: .whitespaces)

            // Code blocks
            if trimmed.hasPrefix("```") {
                if inCodeBlock {
                    html += "<code>\(escapeHTML(codeBlockContent))</code></pre>\n"
                    inCodeBlock = false
                    codeBlockContent = ""
                    codeBlockLang = ""
                } else {
                    closeList(&html, &inList, &listType)
                    closeBlockquote(&html, &inBlockquote)
                    inCodeBlock = true
                    codeBlockLang = String(trimmed.dropFirst(3)).trimmingCharacters(in: .whitespaces)
                    let langAttr = codeBlockLang.isEmpty ? "" : " class=\"language-\(escapeHTML(codeBlockLang))\""
                    html += "<pre\(langAttr)>"
                }
                continue
            }

            if inCodeBlock {
                if !codeBlockContent.isEmpty { codeBlockContent += "\n" }
                codeBlockContent += line
                continue
            }

            // Blank lines
            if trimmed.isEmpty {
                closeList(&html, &inList, &listType)
                closeBlockquote(&html, &inBlockquote)
                continue
            }

            // Headings
            if let heading = parseHeading(trimmed) {
                closeList(&html, &inList, &listType)
                closeBlockquote(&html, &inBlockquote)
                html += heading
                continue
            }

            // Horizontal rules
            if trimmed.allSatisfy({ $0 == "-" || $0 == "*" || $0 == "_" || $0 == " " }) && trimmed.filter({ $0 != " " }).count >= 3 {
                let chars = Set(trimmed.filter { $0 != " " })
                if chars.count == 1 {
                    closeList(&html, &inList, &listType)
                    closeBlockquote(&html, &inBlockquote)
                    html += "<hr>\n"
                    continue
                }
            }

            // Blockquotes
            if trimmed.hasPrefix(">") {
                if !inBlockquote {
                    closeList(&html, &inList, &listType)
                    html += "<blockquote>\n"
                    inBlockquote = true
                }
                let quoteContent = String(trimmed.dropFirst(1)).trimmingCharacters(in: .whitespaces)
                html += "<p>\(inlineFormat(quoteContent))</p>\n"
                continue
            }

            // Unordered lists
            if trimmed.hasPrefix("- ") || trimmed.hasPrefix("* ") || trimmed.hasPrefix("+ ") {
                closeBlockquote(&html, &inBlockquote)
                if !inList || listType != "ul" {
                    closeList(&html, &inList, &listType)
                    html += "<ul>\n"
                    inList = true
                    listType = "ul"
                }
                let item = String(trimmed.dropFirst(2))
                html += "<li>\(inlineFormat(item))</li>\n"
                continue
            }

            // Ordered lists
            if let dotIndex = trimmed.firstIndex(of: "."),
               trimmed[trimmed.startIndex..<dotIndex].allSatisfy({ $0.isNumber }),
               trimmed.index(after: dotIndex) < trimmed.endIndex,
               trimmed[trimmed.index(after: dotIndex)] == " " {
                closeBlockquote(&html, &inBlockquote)
                if !inList || listType != "ol" {
                    closeList(&html, &inList, &listType)
                    html += "<ol>\n"
                    inList = true
                    listType = "ol"
                }
                let item = String(trimmed[trimmed.index(trimmed.index(after: dotIndex), offsetBy: 1)...])
                html += "<li>\(inlineFormat(item))</li>\n"
                continue
            }

            // Paragraph
            closeList(&html, &inList, &listType)
            closeBlockquote(&html, &inBlockquote)
            html += "<p>\(inlineFormat(trimmed))</p>\n"
        }

        closeList(&html, &inList, &listType)
        closeBlockquote(&html, &inBlockquote)

        return html
    }

    private static func closeList(_ html: inout String, _ inList: inout Bool, _ listType: inout String) {
        if inList {
            html += "</\(listType)>\n"
            inList = false
            listType = ""
        }
    }

    private static func closeBlockquote(_ html: inout String, _ inBlockquote: inout Bool) {
        if inBlockquote {
            html += "</blockquote>\n"
            inBlockquote = false
        }
    }

    private static func parseHeading(_ line: String) -> String? {
        var level = 0
        for char in line {
            if char == "#" { level += 1 } else { break }
        }
        guard level >= 1 && level <= 6, line.count > level, line[line.index(line.startIndex, offsetBy: level)] == " " else {
            return nil
        }
        let text = String(line.dropFirst(level + 1))
        return "<h\(level)>\(inlineFormat(text))</h\(level)>\n"
    }

    private static func inlineFormat(_ text: String) -> String {
        var result = escapeHTML(text)

        // Images: ![alt](src) - must be before links
        result = result.replacingOccurrences(
            of: "!\\[([^\\]]*)\\]\\(([^)]+)\\)",
            with: "<img src=\"$2\" alt=\"$1\" style=\"max-width:100%;height:auto;\">",
            options: .regularExpression
        )

        // Links: [text](url)
        result = result.replacingOccurrences(
            of: "\\[([^\\]]*)\\]\\(([^)]+)\\)",
            with: "<a href=\"$2\">$1</a>",
            options: .regularExpression
        )

        // Bold+italic: ***text*** or ___text___
        result = result.replacingOccurrences(
            of: "(\\*{3}|_{3})(.+?)\\1",
            with: "<strong><em>$2</em></strong>",
            options: .regularExpression
        )

        // Bold: **text** or __text__
        result = result.replacingOccurrences(
            of: "(\\*{2}|_{2})(.+?)\\1",
            with: "<strong>$2</strong>",
            options: .regularExpression
        )

        // Italic: *text* or _text_
        result = result.replacingOccurrences(
            of: "(\\*|_)(.+?)\\1",
            with: "<em>$2</em>",
            options: .regularExpression
        )

        // Inline code: `text`
        result = result.replacingOccurrences(
            of: "`([^`]+)`",
            with: "<code class=\"inline\">$1</code>",
            options: .regularExpression
        )

        // Strikethrough: ~~text~~
        result = result.replacingOccurrences(
            of: "~~(.+?)~~",
            with: "<del>$1</del>",
            options: .regularExpression
        )

        return result
    }

    private static func escapeHTML(_ text: String) -> String {
        text.replacingOccurrences(of: "&", with: "&amp;")
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
            .replacingOccurrences(of: "\"", with: "&quot;")
    }

    private static func wrapHTML(body: String, title: String) -> String {
        """
        <!DOCTYPE html>
        <html>
        <head>
        <meta charset="utf-8">
        <title>\(escapeHTML(title))</title>
        <style>
        \(css)
        </style>
        </head>
        <body>
        <div class="container">
        \(body)
        </div>
        </body>
        </html>
        """
    }

    private static let css = """
        :root {
            color-scheme: light dark;
        }
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Helvetica Neue", sans-serif;
            line-height: 1.7;
            margin: 0;
            padding: 0;
            background: transparent;
        }
        @media (prefers-color-scheme: dark) {
            body { color: #e0e0e0; }
            a { color: #6cb6ff; }
            code.inline { background: rgba(255,255,255,0.1); }
            pre { background: rgba(255,255,255,0.06); }
            pre code { color: #e0e0e0; }
            blockquote { border-left-color: #555; color: #aaa; }
            hr { border-color: #444; }
            h1, h2 { border-bottom-color: rgba(255,255,255,0.1); }
        }
        @media (prefers-color-scheme: light) {
            body { color: #1a1a1a; }
            a { color: #0055aa; }
            code.inline { background: rgba(0,0,0,0.06); }
            pre { background: #f6f8fa; }
            pre code { color: #1a1a1a; }
            blockquote { border-left-color: #ddd; color: #666; }
            hr { border-color: #e0e0e0; }
            h1, h2 { border-bottom-color: rgba(0,0,0,0.1); }
        }
        .container {
            max-width: 860px;
            margin: 0 auto;
            padding: 32px 40px;
        }
        h1 { font-size: 1.8em; font-weight: 700; padding-bottom: 8px; border-bottom: 1px solid; margin-top: 32px; }
        h2 { font-size: 1.4em; font-weight: 600; padding-bottom: 6px; border-bottom: 1px solid; margin-top: 28px; }
        h3 { font-size: 1.2em; font-weight: 600; margin-top: 24px; }
        h4 { font-size: 1.05em; font-weight: 600; margin-top: 20px; }
        h5, h6 { font-size: 1em; font-weight: 600; margin-top: 16px; }
        p { margin: 12px 0; }
        img { max-width: 100%; height: auto; border-radius: 6px; margin: 8px 0; }
        code.inline {
            font-family: "SF Mono", Menlo, monospace;
            font-size: 0.88em;
            padding: 2px 6px;
            border-radius: 4px;
        }
        pre {
            border-radius: 8px;
            padding: 16px;
            overflow-x: auto;
            margin: 16px 0;
        }
        pre code {
            font-family: "SF Mono", Menlo, monospace;
            font-size: 0.88em;
            white-space: pre;
        }
        blockquote {
            border-left: 4px solid;
            margin: 16px 0;
            padding: 4px 16px;
        }
        blockquote p { margin: 4px 0; }
        ul, ol { padding-left: 28px; margin: 12px 0; }
        li { margin: 4px 0; }
        hr { border: none; border-top: 1px solid; margin: 24px 0; }
        del { opacity: 0.5; }
        a { text-decoration: none; }
        a:hover { text-decoration: underline; }
    """
}
