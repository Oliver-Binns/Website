import Foundation
import YoutubePublishPlugin

struct TitledYoutubeRenderer: YoutubeRenderer {
    func render(youtube: EmbeddedYoutube) throws -> String {
        youtube.html.replacingOccurrences(of: "<iframe", with: "<iframe title=\"YouTube video\"")
    }
}
