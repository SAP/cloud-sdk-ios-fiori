// Generated using Sourcery 2.1.7 — https://github.com/krzysztofzablocki/Sourcery
// DO NOT EDIT
import Foundation
import SwiftUI

/// A Fiori container that displays caller-supplied web content with a processing indicator and a Cancel action.
///
/// Supply the web content as a SwiftUI view and update `isProcessing` from the caller's loading state.
/// The caller handles cancellation, web navigation, and presentation or dismissal.
/// Place the container inside a navigation container to display its Cancel action, and use
/// SwiftUI navigation modifiers to configure the title.
public struct FioriWebViewContainer {
    let cancelAction: any View
    /// The web content to display in the container.
    let webContent: any View
    /// Indicates whether the processing indicator is visible. The default is `false`.
    let isProcessing: Bool
    /// The action to perform when Cancel is tapped. The caller decides whether to dismiss the container.
    let didCancel: (() -> Void)?

    @Environment(\.fioriWebViewContainerStyle) var style

    var componentIdentifier: String = FioriWebViewContainer.identifier

    fileprivate var _shouldApplyDefaultStyle = true

    public init(@ViewBuilder cancelAction: () -> any View = { FioriButton { _ in Text("Cancel".localizedFioriString()) } },
                @ViewBuilder webContent: () -> any View,
                isProcessing: Bool = false,
                didCancel: (() -> Void)? = nil,
                componentIdentifier: String? = FioriWebViewContainer.identifier)
    {
        self.cancelAction = CancelAction(cancelAction: cancelAction, componentIdentifier: componentIdentifier)
        self.webContent = webContent()
        self.isProcessing = isProcessing
        self.didCancel = didCancel
        self.componentIdentifier = componentIdentifier ?? FioriWebViewContainer.identifier
    }
}

public extension FioriWebViewContainer {
    static let identifier = "fiori_fioriwebviewcontainer_component"
}

public extension FioriWebViewContainer {
    init(cancelAction: FioriButton? = FioriButton { _ in Text("Cancel".localizedFioriString()) },
         webContent: any View,
         isProcessing: Bool = false,
         didCancel: (() -> Void)? = nil)
    {
        self.init(cancelAction: { cancelAction }, webContent: { webContent }, isProcessing: isProcessing, didCancel: didCancel)
    }
}

public extension FioriWebViewContainer {
    init(_ configuration: FioriWebViewContainerConfiguration) {
        self.init(configuration, shouldApplyDefaultStyle: false)
    }

    internal init(_ configuration: FioriWebViewContainerConfiguration, shouldApplyDefaultStyle: Bool) {
        self.cancelAction = configuration.cancelAction
        self.webContent = configuration.webContent
        self.isProcessing = configuration.isProcessing
        self.didCancel = configuration.didCancel
        self._shouldApplyDefaultStyle = shouldApplyDefaultStyle
        self.componentIdentifier = configuration.componentIdentifier
    }
}

extension FioriWebViewContainer: View {
    public var body: some View {
        if self._shouldApplyDefaultStyle {
            self.defaultStyle()
        } else {
            self.style.resolve(configuration: .init(componentIdentifier: self.componentIdentifier, cancelAction: .init(self.cancelAction), webContent: .init(self.webContent), isProcessing: self.isProcessing, didCancel: self.didCancel)).typeErased
                .transformEnvironment(\.fioriWebViewContainerStyleStack) { stack in
                    if !stack.isEmpty {
                        stack.removeLast()
                    }
                }
        }
    }
}

private extension FioriWebViewContainer {
    func shouldApplyDefaultStyle(_ bool: Bool) -> some View {
        var s = self
        s._shouldApplyDefaultStyle = bool
        return s
    }

    func defaultStyle() -> some View {
        FioriWebViewContainer(.init(componentIdentifier: self.componentIdentifier, cancelAction: .init(self.cancelAction), webContent: .init(self.webContent), isProcessing: self.isProcessing, didCancel: self.didCancel))
            .shouldApplyDefaultStyle(false)
            .fioriWebViewContainerStyle(FioriWebViewContainerFioriStyle.ContentFioriStyle())
            .typeErased
    }
}
