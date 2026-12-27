import Foundation
import Plot
import Publish

/// A full list of a section's items (e.g. every post on `/posts/`), in the
/// same style as the homepage Writing list, with each item's description.
struct ItemList: Component {
    var items: [Item<OliverBinns>]
    /// Only posts have meaningful dates; other sections' dates just set order.
    var showsDates: Bool

    var body: Component {
        List(items) { item in
            ListItem {
                Div {
                    Link(item.title, url: item.path.absoluteString)
                        .class("post-link")
                    if !item.description.isEmpty {
                        Paragraph(item.description).class("post-description")
                    }
                }
                if showsDates {
                    Span(item.listMeta).class("post-meta")
                }
            }
        }
        .class("post-list")
    }
}

private extension Item where Site == OliverBinns {
    /// e.g. "24 May 2025 · Terraform, Google Play"
    var listMeta: String {
        let tagList = tags.map(\.string).joined(separator: ", ")
        return [DateFormatter.dayMonthYear.string(from: date), tagList]
            .filter { !$0.isEmpty }
            .joined(separator: " · ")
    }
}
