import Plot

extension ElementDefinitions {
    enum Main: ElementDefinition { static var wrapper = Node.main }
    enum Section: ElementDefinition { static var wrapper = Node.section }
}

typealias Main = ElementComponent<ElementDefinitions.Main>
typealias SectionElement = ElementComponent<ElementDefinitions.Section>
