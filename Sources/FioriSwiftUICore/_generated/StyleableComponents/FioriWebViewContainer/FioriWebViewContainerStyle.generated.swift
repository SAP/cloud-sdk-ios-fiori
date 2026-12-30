// Generated using Sourcery 2.1.7 — https://github.com/krzysztofzablocki/Sourcery
// DO NOT EDIT
import Foundation
import SwiftUI

public protocol FioriWebViewContainerStyle: DynamicProperty {
    associatedtype Body: View

    func makeBody(_ configuration: FioriWebViewContainerConfiguration) -> Body
}

struct AnyFioriWebViewContainerStyle: FioriWebViewContainerStyle {
    let content: (FioriWebViewContainerConfiguration) -> any View

    init(@ViewBuilder _ content: @escaping (FioriWebViewContainerConfiguration) -> any View) {
        self.content = content
    }

    public func makeBody(_ configuration: FioriWebViewContainerConfiguration) -> some View {
        self.content(configuration).typeErased
    }
}

public struct FioriWebViewContainerConfiguration {
    public var componentIdentifier: String = "fiori_fioriwebviewcontainer_component"
    public let cancelAction: CancelAction
    public let webContent: WebContent
    public let isProcessing: Bool
    public let didCancel: (() -> Void)?

    public typealias CancelAction = ConfigurationViewWrapper
    public typealias WebContent = ConfigurationViewWrapper
}

extension FioriWebViewContainerConfiguration {
    func isDirectChild(_ componentIdentifier: String) -> Bool {
        componentIdentifier == self.componentIdentifier
    }
}

public struct FioriWebViewContainerFioriStyle: FioriWebViewContainerStyle {
    public func makeBody(_ configuration: FioriWebViewContainerConfiguration) -> some View {
        FioriWebViewContainer(configuration)
            .cancelActionStyle(CancelActionFioriStyle(fioriWebViewContainerConfiguration: configuration))
    }
}
