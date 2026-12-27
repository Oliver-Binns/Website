import Plot

struct SiteHeader: Component {
    var body: Component {
        Header {
            Wrapper {
                Link("Oliver Binns", url: "/").class("site-title")
                Navigation {
                    Link("Highlights", url: "/#highlights")
                    Link("Apps", url: "/#apps")
                    Link("Speaking", url: "/#speaking")
                    Link("Experience", url: "/#experience")
                    Link("Writing", url: "/#writing")
                }
                .class("nav-links")
                .accessibilityLabel("Primary")
                Link("Get in touch", url: "mailto:mail@oliverbinns.co.uk")
                    .class("btn btn-dark")
            }.class("header-content")
        }
    }
}
