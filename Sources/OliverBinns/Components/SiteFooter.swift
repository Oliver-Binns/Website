import Plot

struct SiteFooter: Component {
    var body: Component {
        Footer {
            Wrapper {
                Div {
                    H2("Let's talk mobile.")
                    Link("mail@oliverbinns.co.uk", url: "mailto:mail@oliverbinns.co.uk")
                        .class("footer-email")
                }
                Navigation {
                    Link(url: "https://www.github.com/oliver-binns") {
                        Image(url: "/Images/github.svg", description: "GitHub Logo")
                            .class("icon")
                        Text("oliver-binns")
                    }.linkTarget(.blank)
                    Link(url: "https://bsky.app/profile/oliverbinns.co.uk") {
                        Image(url: "/Images/bluesky.svg", description: "Bluesky Logo")
                            .class("icon")
                        Text("oliverbinns.co.uk")
                    }.linkTarget(.blank)
                    Link(url: "https://www.linkedin.com/in/obinns/") {
                        Image(url: "/Images/in.svg", description: "LinkedIn Logo")
                            .class("icon")
                        Text("obinns")
                    }.linkTarget(.blank)
                }
                .class("footer-links")
                .accessibilityLabel("Social links")
                Div {
                    Link("Accessibility", url: "/accessibility/")
                }.class("footer-legal")
            }.class("footer-content")
        }
    }
}
