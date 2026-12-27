import Foundation
import Ink
import Publish

extension Plugin {
    /// Safari only lets keyboard users scroll an element if it can be focused.
    static var focusableCodeBlocks: Self {
        Plugin(name: "Focusable code blocks") { context in
            context.markdownParser.addModifier(Modifier(target: .codeBlocks) { html, _ in
                html.replacingOccurrences(of: "<pre><code", with: "<pre><code tabindex=\"0\"")
            })
        }
    }
}
