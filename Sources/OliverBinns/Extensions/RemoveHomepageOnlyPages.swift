import Publish

extension PublishingStep where Site == OliverBinns {
    /// Publish generates pages for every section, but these are only shown on the homepage.
    static var removeHomepageOnlyPages: Self {
        .step(named: "Remove homepage-only pages") { context in
            for section in [OliverBinns.SectionID.apps, .speaking, .experience] {
                try context.outputFolder(at: Path(section.rawValue)).delete()
            }
        }
    }
}
