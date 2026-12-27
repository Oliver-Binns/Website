import Plot

struct PageLayout: Component {
    @ComponentBuilder let content: () -> Component

    var body: Component {
        ComponentGroup {
            Link("Skip to main content", url: "#main").class("skip-link")
            SiteHeader()
            // The tabindex lets the skip link move keyboard focus, not just scroll.
            Main { content() }
                .id("main")
                .attribute(named: "tabindex", value: "-1")
            SiteFooter()
        }
    }
}
