import Foundation
import Ink
import Plot
import Publish

extension Plugin {
    /// Renders `> youtube <url>`, followed by a `> title <title>` line, as an embedded video.
    static var youtubeVideos: Self {
        Plugin(name: "YouTube videos") { context in
            context.markdownParser.addModifier(Modifier(target: .blockquotes) { html, markdown in
                guard markdown.hasPrefix("> youtube ") else { return html }

                let lines = markdown.components(separatedBy: .newlines)
                let url = URLComponents(string: String(lines[0].dropFirst("> youtube ".count)))
                let title = lines.first { $0.hasPrefix("> title ") }?.dropFirst("> title ".count)

                guard let id = url?.queryItems?.first(where: { $0.name == "v" })?.value, let title else {
                    fatalError("A YouTube video needs a watch link and a title:\n\(markdown)")
                }
                return YoutubeVideo(id: id, title: String(title)).render()
            })
        }
    }
}

private struct YoutubeVideo: Component {
    let id: String
    let title: String

    var body: Component {
        Div {
            IFrame(url: "https://www.youtube.com/embed/\(id)",
                   addBorder: false,
                   allowFullScreen: true,
                   enabledFeatureNames: ["encrypted-media", "picture-in-picture"])
                // Plot doesn't escape attribute values.
                .attribute(named: "title", value: title.replacingOccurrences(of: "\"", with: "&quot;"))
        }
        .class("youtube")
    }
}
