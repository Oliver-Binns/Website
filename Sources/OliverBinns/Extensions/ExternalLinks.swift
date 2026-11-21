import Ink
import Publish

extension Plugin {
    /// Markdown has no syntax for link targets, so add `target="_blank"` to
    /// every external (http/https) Markdown link across the site, matching
    /// the `.linkTarget(.blank)` used for external links in the theme.
    static var externalLinksInNewTab: Self {
        Plugin(name: "External links in new tab") { context in
            context.markdownParser.addModifier(Modifier(target: .links) { html, _ in
                let externalLink = "<a href=\"http"
                guard html.hasPrefix(externalLink) else { return html }
                return "<a target=\"_blank\" href=\"http" + html.dropFirst(externalLink.count)
            })
        }
    }

    /// Code blocks scroll horizontally, so make each one focusable and give
    /// it a name, so keyboard users can scroll it (WCAG 2.1.1).
    static var accessibleCodeBlocks: Self {
        Plugin(name: "Accessible code blocks") { context in
            context.markdownParser.addModifier(Modifier(target: .codeBlocks) { html, _ in
                guard html.hasPrefix("<pre>") else { return html }
                return "<pre tabindex=\"0\" role=\"region\" aria-label=\"Code sample\">"
                    + html.dropFirst("<pre>".count)
            })
        }
    }
}
