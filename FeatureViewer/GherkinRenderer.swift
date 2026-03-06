import Foundation

struct GherkinRenderer {
    static func render(_ content: String, title: String) -> String {
        let lines = content.components(separatedBy: "\n")
        var bodyHTML = ""

        for line in lines {
            let trimmed = line.trimmingCharacters(in: .whitespaces)

            if trimmed.isEmpty {
                bodyHTML += "<div class=\"blank-line\">&nbsp;</div>\n"
            } else if trimmed.hasPrefix("Feature:") {
                let text = escapeHTML(String(trimmed.dropFirst("Feature:".count)).trimmingCharacters(in: .whitespaces))
                bodyHTML += "<h1><span class=\"keyword\">Feature:</span> \(text)</h1>\n"
            } else if trimmed.hasPrefix("Scenario Outline:") {
                let text = escapeHTML(String(trimmed.dropFirst("Scenario Outline:".count)).trimmingCharacters(in: .whitespaces))
                bodyHTML += "<div class=\"scenario\"><h2><span class=\"keyword\">Scenario Outline:</span> \(text)</h2></div>\n"
            } else if trimmed.hasPrefix("Scenario:") {
                let text = escapeHTML(String(trimmed.dropFirst("Scenario:".count)).trimmingCharacters(in: .whitespaces))
                bodyHTML += "<div class=\"scenario\"><h2><span class=\"keyword\">Scenario:</span> \(text)</h2></div>\n"
            } else if trimmed.hasPrefix("Background:") {
                let text = escapeHTML(String(trimmed.dropFirst("Background:".count)).trimmingCharacters(in: .whitespaces))
                bodyHTML += "<div class=\"scenario\"><h2><span class=\"keyword\">Background:</span> \(text)</h2></div>\n"
            } else if trimmed.hasPrefix("Rule:") {
                let text = escapeHTML(String(trimmed.dropFirst("Rule:".count)).trimmingCharacters(in: .whitespaces))
                bodyHTML += "<h2 class=\"rule\"><span class=\"keyword\">Rule:</span> \(text)</h2>\n"
            } else if trimmed.hasPrefix("Examples:") || trimmed.hasPrefix("Scenarios:") {
                bodyHTML += "<h3><span class=\"keyword\">\(escapeHTML(trimmed))</span></h3>\n"
            } else if trimmed.hasPrefix("@") {
                let tags = trimmed.components(separatedBy: .whitespaces).filter { $0.hasPrefix("@") }
                let tagSpans = tags.map { "<span class=\"tag\">\(escapeHTML($0))</span>" }.joined(separator: " ")
                bodyHTML += "<div class=\"tags\">\(tagSpans)</div>\n"
            } else if trimmed.hasPrefix("|") {
                let cells = trimmed.components(separatedBy: "|")
                    .map { $0.trimmingCharacters(in: .whitespaces) }
                    .filter { !$0.isEmpty }
                let cellsHTML = cells.map { "<td>\(escapeHTML($0))</td>" }.joined()
                bodyHTML += "<table class=\"data-table\"><tr>\(cellsHTML)</tr></table>\n"
            } else if trimmed.hasPrefix("#") {
                bodyHTML += "<div class=\"comment\">\(escapeHTML(trimmed))</div>\n"
            } else if trimmed.hasPrefix("\"\"\"") || trimmed.hasPrefix("```") {
                bodyHTML += "<div class=\"docstring\">\(escapeHTML(trimmed))</div>\n"
            } else {
                let highlighted = highlightStep(trimmed)
                bodyHTML += "<div class=\"step\">\(highlighted)</div>\n"
            }
        }

        return wrapHTML(body: bodyHTML, title: title)
    }

    private static func highlightStep(_ line: String) -> String {
        let keywords = ["Given", "When", "Then", "And", "But", "*"]
        for keyword in keywords {
            if line.hasPrefix(keyword + " ") || line == keyword {
                let rest = escapeHTML(String(line.dropFirst(keyword.count)))
                return "<span class=\"step-keyword\">\(keyword)</span>\(rest)"
            }
        }
        return escapeHTML(line)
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
            line-height: 1.6;
            margin: 0;
            padding: 0;
            background: transparent;
        }
        @media (prefers-color-scheme: dark) {
            body { color: #e0e0e0; }
            .keyword { color: #7aafff; }
            .step-keyword { color: #82d882; }
            .tag { color: #c0a0ff; background: rgba(192, 160, 255, 0.1); }
            .comment { color: #888; }
            .data-table td { border-color: #555; }
            .scenario h2 { border-left-color: #7aafff; }
        }
        @media (prefers-color-scheme: light) {
            body { color: #1a1a1a; }
            .keyword { color: #0055aa; }
            .step-keyword { color: #2e7d32; }
            .tag { color: #7b1fa2; background: rgba(123, 31, 162, 0.08); }
            .comment { color: #999; }
            .data-table td { border-color: #ddd; }
            .scenario h2 { border-left-color: #0055aa; }
        }
        .container {
            max-width: 860px;
            margin: 0 auto;
            padding: 32px 40px;
        }
        h1 {
            font-size: 1.6em;
            font-weight: 700;
            margin-bottom: 24px;
            padding-bottom: 12px;
            border-bottom: 2px solid rgba(128,128,128,0.2);
        }
        .keyword {
            font-weight: 700;
        }
        .scenario {
            margin-top: 8px;
        }
        .scenario h2 {
            font-size: 1.15em;
            font-weight: 600;
            margin: 0;
            padding-left: 12px;
            border-left: 3px solid;
        }
        .rule {
            font-size: 1.3em;
            margin-top: 28px;
        }
        .tags {
            margin: 20px 0 4px 0;
        }
        .tag {
            font-family: "SF Mono", Menlo, monospace;
            font-size: 0.8em;
            padding: 2px 8px;
            border-radius: 4px;
            font-weight: 500;
        }
        .step {
            padding: 2px 0 2px 28px;
            font-size: 0.95em;
        }
        .step-keyword {
            font-weight: 600;
            margin-right: 2px;
        }
        .blank-line {
            height: 8px;
        }
        .comment {
            font-style: italic;
            padding-left: 28px;
            font-size: 0.9em;
        }
        .data-table {
            margin: 4px 0 4px 28px;
            border-collapse: collapse;
        }
        .data-table td {
            border: 1px solid;
            padding: 4px 12px;
            font-family: "SF Mono", Menlo, monospace;
            font-size: 0.85em;
        }
        .docstring {
            font-family: "SF Mono", Menlo, monospace;
            font-size: 0.85em;
            padding-left: 28px;
        }
        h3 {
            font-size: 1em;
            margin: 16px 0 4px 14px;
        }
    """
}
