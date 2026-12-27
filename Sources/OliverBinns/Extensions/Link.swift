import Plot

extension Link {
    /// Adds the subject for screen readers, so links with the same text can be told apart.
    init(_ title: String, about subject: String, url: String) {
        self.init(url: url) {
            Text(title)
            Span(": \(subject)").class("visually-hidden")
        }
    }
}
