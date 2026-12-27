import Foundation
import Plot
import Publish

extension Theme where Site == OliverBinns {
    static var oliver: Self {
        Theme(htmlFactory: OliverHTMLFactory(),
              resourcePaths: [
                "Resources/Theme/styles.css"
              ])
    }
}

private struct OliverHTMLFactory: HTMLFactory {
    func makeIndexHTML(for index: Index,
                       context: PublishingContext<OliverBinns>) throws -> HTML {
        HTML(
            .lang(context.site.language),
            .head(for: index, on: context.site),
            .global,
            .body {
                PageLayout {
                    Hero()

                    Highlights()

                    Apps(section: context.sections[.apps])

                    Speaking(section: context.sections[.speaking])

                    Experience(section: context.sections[.experience])

                    Writing(section: context.sections[.posts])
                }
            }
        )
    }

    func makeSectionHTML(for section: Section<OliverBinns>,
                         context: PublishingContext<Site>) throws -> HTML {
        HTML(
            .lang(context.site.language),
            .head(for: section, on: context.site),
            .global,
            .body {
                PageLayout {
                    Wrapper {
                        H1(section.title)
                        if !section.description.isEmpty {
                            Paragraph(section.description).class("section-intro")
                        }
                        ItemList(items: section.items.sorted { $0.date > $1.date },
                                 showsDates: section.id == .posts)
                    }.class("list-page")
                }
            }
        )
    }

    func makeItemHTML(for item: Item<OliverBinns>,
                      context: PublishingContext<OliverBinns>) throws -> HTML {
        HTML(
            .lang(context.site.language),
            .head(for: item, on: context.site),
            .global,
            .body(
                .class("item-page"),
                .components {
                    PageLayout {
                        Wrapper {
                            Article {
                                Div {
                                    H1(item.title)
                                    if let byline = item.byline {
                                        Paragraph(byline).class("post-byline")
                                    }
                                    item.content.body
                                    if item.sectionID == .speaking {
                                        TalkLinks(item: item)
                                    }
                                }
                                .class("content")
                                .class("post-content")
                            }
                        }.class("post-page")
                    }
                }
            ),
            .scripts
        )
    }

    func makePageHTML(for page: Page,
                      context: PublishingContext<OliverBinns>) throws -> HTML {
        HTML(
            .lang(context.site.language),
            .head(for: page, on: context.site),
            .global,
            .body {
                PageLayout {
                    Wrapper(page.body)
                }
            }
        )
    }

    func makeTagListHTML(for page: TagListPage,
                         context: PublishingContext<OliverBinns>) throws -> HTML? {
        nil
    }

    func makeTagDetailsHTML(for page: TagDetailsPage,
                            context: PublishingContext<OliverBinns>) throws -> HTML? {
        nil
    }
}

extension Item<OliverBinns>: @retroactive Comparable {
    public static func < (lhs: Publish.Item<Site>, rhs: Publish.Item<Site>) -> Bool {
        lhs.date > rhs.date
    }
}

private extension Item where Site == OliverBinns {
    var byline: String? {
        switch sectionID {
        case .posts: "\(DateFormatter.dayMonthYear.string(from: date)) · \(readingTime.minutes) min read"
        case .speaking: eventAndMonth
        case .experience: metadata.period
        case .apps: nil
        }
    }
}
