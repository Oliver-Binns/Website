import Plot

/// A full-width homepage section with an anchor `id`, wrapping its
/// content in the shared max-width `Wrapper`. Alternating backgrounds
/// (`#fffdf7` / `#f6f1e1`, matching `redesign/Main.dc.html`) are applied via
/// CSS `nth-of-type`, not a per-instance parameter.
struct PageSection: Component {
    private let id: String
    private let label: String
    private let content: ComponentGroup

    init(id: String, label: String, @ComponentBuilder content: () -> ComponentGroup) {
        self.id = id
        self.label = label
        self.content = content()
    }

    var body: Component {
        SectionElement {
            Wrapper { content }
        }
        .class("section")
        .id(id)
        .accessibilityLabel(label)
    }
}
