import FioriThemeManager
import Foundation
import SwiftUI

/// The default layout for caller-supplied web content, a processing indicator, and a Cancel action.
public struct FioriWebViewContainerBaseStyle: FioriWebViewContainerStyle {
    @State private var isWebViewLoading = false

    public func makeBody(_ configuration: FioriWebViewContainerConfiguration) -> some View {
        configuration.webContent
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .overlay {
                if configuration.isProcessing || self.isWebViewLoading {
                    ProcessingIndicator()
                        .accessibilityIdentifier("processingIndicator")
                        .allowsHitTesting(false)
                }
            }
            .onPreferenceChange(FioriWebViewLoadingPreferenceKey.self) { self.isWebViewLoading = $0 }
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                if !configuration.cancelAction.isEmpty {
                    ToolbarItem(placement: .topBarLeading) {
                        configuration.cancelAction
                            .fixedSize()
                            .onSimultaneousTapGesture {
                                configuration.didCancel?()
                            }
                            .accessibilityIdentifier("cancelButton")
                    }
                }
            }
    }
}

extension FioriWebViewContainerFioriStyle {
    struct ContentFioriStyle: FioriWebViewContainerStyle {
        func makeBody(_ configuration: FioriWebViewContainerConfiguration) -> some View {
            FioriWebViewContainer(configuration)
                .background(Color.preferredColor(.primaryBackground))
                .tint(Color.preferredColor(.tintColor))
        }
    }

    struct CancelActionFioriStyle: CancelActionStyle {
        let fioriWebViewContainerConfiguration: FioriWebViewContainerConfiguration

        func makeBody(_ configuration: CancelActionConfiguration) -> some View {
            CancelAction(configuration)
                .fioriButtonStyle(FioriNavigationButtonStyle())
        }
    }
}
