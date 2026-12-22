@testable import FioriSwiftUICore
import SwiftUI
import XCTest

final class MenuSelectionTests: XCTestCase {
    // MARK: - Helpers

    private struct MockMenuSelectionItem: MenuSelectionItemProtocol {
        var icon: Image?
        var title: AttributedString
    }

    private func makeConfiguration(
        componentIdentifier: String = MenuSelection.identifier,
        actionView: any View = EmptyView(),
        isExpanded: Binding<Bool> = .constant(false),
        itemCount: Int = 5
    ) -> MenuSelectionConfiguration {
        MenuSelectionConfiguration(
            componentIdentifier: componentIdentifier,
            action: MenuSelectionConfiguration.Action(actionView),
            isExpanded: isExpanded,
            menuItems: {
                (0 ..< itemCount).map { index in
                    MenuSelectionItem(title: AttributedString("Item \(index)"))
                }
            }
        )
    }

    // MARK: - Initialization & Properties

    func testMenuSelection_StaticIdentifier() {
        XCTAssertEqual(MenuSelection.identifier, "fiori_menuselection_component")
    }

    func testMenuSelection_DefaultInitialization() {
        var expanded = false
        let binding = Binding(get: { expanded }, set: { expanded = $0 })

        let menuSelection = MenuSelection(isExpanded: binding)

        XCTAssertEqual(menuSelection.componentIdentifier, MenuSelection.identifier)
        XCTAssertFalse(menuSelection.isExpanded)
        XCTAssertTrue(menuSelection.menuItems().isEmpty)
        XCTAssertTrue(menuSelection.isEmpty)
        XCTAssertNotNil(menuSelection.body)
    }

    func testMenuSelection_ViewBuilderInitialization() {
        var expanded = true
        let binding = Binding(get: { expanded }, set: { expanded = $0 })

        let menuSelection = MenuSelection(
            action: { Text("Show More") },
            isExpanded: binding,
            menuItems: {
                [
                    Text("First"),
                    Text("Second"),
                    Text("Third")
                ]
            },
            componentIdentifier: "custom_menuselection_id"
        )

        XCTAssertEqual(menuSelection.componentIdentifier, "custom_menuselection_id")
        XCTAssertTrue(menuSelection.isExpanded)
        XCTAssertEqual(menuSelection.menuItems().count, 3)
        XCTAssertFalse(menuSelection.isEmpty)
        XCTAssertNotNil(menuSelection.body)
    }

    func testMenuSelection_FioriButtonInitializer() {
        let button = FioriButton(title: AttributedString("View All"))
        let menuSelection = MenuSelection(
            action: button,
            isExpanded: .constant(false),
            menuItems: {
                [
                    MenuSelectionItem(title: AttributedString("Option A")),
                    MenuSelectionItem(title: AttributedString("Option B"))
                ]
            }
        )

        XCTAssertEqual(menuSelection.componentIdentifier, MenuSelection.identifier)
        XCTAssertEqual(menuSelection.menuItems().count, 2)
        XCTAssertFalse(menuSelection.isEmpty)
        XCTAssertNotNil(menuSelection.body)
    }

    func testMenuSelection_FioriButtonInitializerWithNilActionAndNoItems() {
        let menuSelection = MenuSelection(
            action: nil,
            isExpanded: .constant(false)
        )

        XCTAssertTrue(menuSelection.menuItems().isEmpty)
        XCTAssertTrue(menuSelection.isEmpty)
    }

    func testMenuSelection_IsExpandedBindingUpdates() {
        var expanded = false
        let binding = Binding(get: { expanded }, set: { expanded = $0 })

        let menuSelection = MenuSelection(isExpanded: binding) {
            [Text("Item 1")]
        }

        XCTAssertFalse(menuSelection.isExpanded)
        menuSelection.isExpanded = true
        XCTAssertTrue(expanded)
        XCTAssertTrue(menuSelection.isExpanded)
    }

    func testMenuSelection_IsEmptyReflectsActionAndMenuItems() {
        let withActionOnly = MenuSelection(
            action: { Text("Expand") },
            isExpanded: .constant(false),
            menuItems: { [] }
        )
        XCTAssertFalse(withActionOnly.isEmpty)

        let withItemsOnly = MenuSelection(
            action: { EmptyView() },
            isExpanded: .constant(false),
            menuItems: { [Text("Item")] }
        )
        XCTAssertFalse(withItemsOnly.isEmpty)

        let completelyEmpty = MenuSelection(
            action: { EmptyView() },
            isExpanded: .constant(false),
            menuItems: { [] }
        )
        XCTAssertTrue(completelyEmpty.isEmpty)
    }

    func testMenuSelection_ConfigurationInitialization() {
        let config = self.makeConfiguration(
            componentIdentifier: "custom_config_id",
            actionView: Text("More"),
            isExpanded: .constant(true),
            itemCount: 4
        )

        let menuSelection = MenuSelection(config)
        XCTAssertEqual(menuSelection.componentIdentifier, "custom_config_id")
        XCTAssertTrue(menuSelection.isExpanded)
        XCTAssertEqual(menuSelection.menuItems().count, 4)
        XCTAssertNotNil(menuSelection.body)

        let defaultStyled = MenuSelection(config, shouldApplyDefaultStyle: true)
        XCTAssertNotNil(defaultStyled.body)

        let unstyled = MenuSelection(config, shouldApplyDefaultStyle: false)
        XCTAssertNotNil(unstyled.body)
    }

    // MARK: - MenuSelectionConfiguration Tests

    func testMenuSelectionConfiguration_IsDirectChild() {
        let config = self.makeConfiguration()

        XCTAssertTrue(config.isDirectChild(MenuSelection.identifier))
        XCTAssertFalse(config.isDirectChild("other_component"))
        XCTAssertFalse(config.isDirectChild(""))

        let customConfig = self.makeConfiguration(componentIdentifier: "custom_id")
        XCTAssertTrue(customConfig.isDirectChild("custom_id"))
        XCTAssertFalse(customConfig.isDirectChild(MenuSelection.identifier))
    }

    // MARK: - Style Tests

    func testMenuSelectionBaseStyle_MakeBodyAndHelpers() {
        let style = MenuSelectionBaseStyle()
        let configDefaultAction = self.makeConfiguration(isExpanded: .constant(false), itemCount: 6)
        XCTAssertNotNil(style.makeBody(configDefaultAction))

        let configCustomAction = self.makeConfiguration(
            actionView: Text("Custom View All"),
            isExpanded: .constant(false),
            itemCount: 6
        )
        XCTAssertNotNil(style.makeBody(configCustomAction))

        let configExpanded = self.makeConfiguration(isExpanded: .constant(true), itemCount: 6)
        XCTAssertNotNil(style.makeBody(configExpanded))

        let items: [any View] = (0 ..< 5).map { Text("Item \($0)") }
        XCTAssertNotNil(style.defaultAction(items))
        XCTAssertNotNil(style.makeItemsBody(items, isListCollapsed: true))
        XCTAssertNotNil(style.makeItemsBody(items, isListCollapsed: false))
    }

    func testMenuSelectionFioriStyle_MakeBodyAndSubstyles() {
        let config = self.makeConfiguration(actionView: Text("All"), itemCount: 4)

        let fioriStyle = MenuSelectionFioriStyle()
        XCTAssertNotNil(fioriStyle.makeBody(config))

        let contentStyle = MenuSelectionFioriStyle.ContentFioriStyle()
        XCTAssertNotNil(contentStyle.makeBody(config))

        let actionStyle = MenuSelectionFioriStyle.ActionFioriStyle(menuSelectionConfiguration: config)
        let actionConfig = ActionConfiguration(
            componentIdentifier: "fiori_action_component",
            action: ActionConfiguration.Action(Text("All"))
        )
        XCTAssertNotNil(actionStyle.makeBody(actionConfig))

        let resolved = ResolvedMenuSelectionStyle(style: contentStyle, configuration: config)
        XCTAssertNotNil(resolved.body)
    }

    func testMenuSelectionStyle_AnyStyleAndActionStyleModifier() {
        let config = self.makeConfiguration()

        let anyStyle = AnyMenuSelectionStyle { configuration in
            VStack {
                ForEach(Array(configuration.menuItems().enumerated()), id: \.offset) {
                    $0.element.typeErased
                }
            }
        }
        XCTAssertNotNil(anyStyle.makeBody(config))

        let actionStyleWrapper = MenuSelectionActionStyle(style: AnyActionStyle { actionConfig in
            actionConfig.action
        })
        XCTAssertNotNil(actionStyleWrapper.makeBody(config))

        let styledView = MenuSelection(isExpanded: .constant(false)) {
            [Text("Item 1")]
        }
        .menuSelectionStyle(anyStyle)
        .environment(\.maxNumberOfItems, 3)

        XCTAssertNotNil(styledView)
    }

    // MARK: - EnvironmentValues Tests

    func testMaxNumberOfItemsEnvironmentValue() {
        XCTAssertEqual(MaxNumberOfItemsKey.defaultValue, 0)

        var environment = EnvironmentValues()
        XCTAssertEqual(environment.maxNumberOfItems, 0)

        environment.maxNumberOfItems = 5
        XCTAssertEqual(environment.maxNumberOfItems, 5)
    }

    // MARK: - MenuSelectionItem & Protocol Tests

    func testMenuSelectionItem_InitializersAndAction() {
        XCTAssertEqual(MenuSelectionItem.identifier, "fiori_menuselectionitem_component")

        var didTap = false
        let item = MenuSelectionItem(
            icon: Image(systemName: "calendar"),
            title: AttributedString("Calendar")
        ) {
            didTap = true
        }

        XCTAssertEqual(item.componentIdentifier, MenuSelectionItem.identifier)
        XCTAssertFalse(item.isEmpty)
        XCTAssertNotNil(item.body)

        item.action?()
        XCTAssertTrue(didTap)
    }

    func testMenuSelectionItem_ProtocolInitializer() {
        let model = MockMenuSelectionItem(
            icon: Image(systemName: "star"),
            title: AttributedString("Favorite")
        )
        var actionCalled = false

        let item = MenuSelectionItem(model: model) {
            actionCalled = true
        }

        XCTAssertFalse(item.isEmpty)
        XCTAssertNotNil(item.body)
        item.action?()
        XCTAssertTrue(actionCalled)
    }

    func testMenuSelectionItem_ViewBuilderAndConfiguration() {
        let emptyItem = MenuSelectionItem(title: { EmptyView() })
        XCTAssertTrue(emptyItem.isEmpty)

        let customItem = MenuSelectionItem(
            icon: { Image(systemName: "doc") },
            title: { Text("Document") },
            action: nil,
            componentIdentifier: "custom_item_id"
        )
        XCTAssertEqual(customItem.componentIdentifier, "custom_item_id")
        XCTAssertFalse(customItem.isEmpty)

        let itemConfig = MenuSelectionItemConfiguration(
            componentIdentifier: MenuSelectionItem.identifier,
            icon: MenuSelectionItemConfiguration.Icon(Image(systemName: "folder")),
            title: MenuSelectionItemConfiguration.Title(Text("Folder")),
            action: nil
        )
        XCTAssertTrue(itemConfig.isDirectChild(MenuSelectionItem.identifier))
        XCTAssertFalse(itemConfig.isDirectChild("other"))

        let configuredItem = MenuSelectionItem(itemConfig)
        XCTAssertNotNil(configuredItem.body)
        XCTAssertNotNil(MenuSelectionItemBaseStyle().makeBody(itemConfig))
        XCTAssertNotNil(MenuSelectionItemFioriStyle().makeBody(itemConfig))
        XCTAssertNotNil(MenuSelectionItemFioriStyle.ContentFioriStyle().makeBody(itemConfig))
        XCTAssertNotNil(AnyMenuSelectionItemStyle { $0.title }.makeBody(itemConfig))
    }
}
