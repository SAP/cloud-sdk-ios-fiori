import FioriThemeManager
import SwiftUI

/// Presents the biometric enablement or sign-in page using Authentication's existing content slots.
/// detailImage replaces the default icon, subtitle supplies the main explanation, and authInput
/// supplies additional information. The application handles authentication in didSignIn.
public struct BiometricAuthenticationStyle: AuthenticationStyle {
    @Environment(\.self) private var authenticationEnvironment
    @State private var errorMessageShakeCount = 0
    private let symbolName: String
    private var footerContent: (() -> AnyView)?

    /// Creates a biometric layout. The faceid symbol uses FioriIcon.people.biometricFace.
    /// Use faceid or touchid according to the application's capabilities.
    public init(symbolName: String = "faceid") {
        self.symbolName = symbolName
    }

    private var biometricIcon: Image {
        self.symbolName == "faceid" ? FioriIcon.people.biometricFace : Image(systemName: self.symbolName)
    }

    /// Supplies content below the primary action, such as Learn More or an optional Not Now action.
    /// The application owns the supplied actions and their behavior.
    public func withFooterContent(@ViewBuilder _ content: @escaping () -> some View) -> Self {
        var style = self
        style.footerContent = { AnyView(content()) }
        return style
    }

    public func makeBody(_ configuration: AuthenticationConfiguration) -> some View {
        let message = self.authenticationEnvironment.authenticationMessage()
        return GeometryReader { proxy in
            let height = proxy.size.height
            ScrollView {
                VStack(spacing: 0) {
                    configuration.title
                        .font(.fiori(fixedSize: 14, weight: .bold))
                        .fontWeight(.bold)
                        .foregroundStyle(Color.preferredColor(.primaryLabel))
                        .multilineTextAlignment(.center)

                    Group {
                        if configuration.detailImage.isEmpty {
                            self.biometricIcon
                                .resizable()
                                .scaledToFit()
                                .frame(width: 68, height: 68)
                                .foregroundStyle(Color.gray)
                                .accessibilityHidden(true)
                        } else {
                            configuration.detailImage
                        }
                    }
                    .padding(.top, max(32, height * 0.19 - 36))

                    if !configuration.subtitle.isEmpty {
                        configuration.subtitle
                            .font(.fiori(forTextStyle: .body))
                            .foregroundStyle(Color.preferredColor(.primaryLabel))
                            .multilineTextAlignment(.center)
                            .padding(.top, 24)
                    }

                    if !configuration.authInput.isEmpty {
                        configuration.authInput
                            .font(.fiori(forTextStyle: .subheadline))
                            .foregroundStyle(Color.preferredColor(.primaryLabel))
                            .multilineTextAlignment(.center)
                            .padding(.top, 16)
                    }

                    if let message {
                        Text(message)
                            .font(.fiori(forTextStyle: .footnote))
                            .foregroundStyle(Color.preferredColor(.secondaryLabel))
                            .multilineTextAlignment(.center)
                            .padding(.top, 8)
                            .modifier(AuthenticationErrorShakeEffect(animatableData: self.authenticationEnvironment.accessibilityReduceMotion ? 0 : CGFloat(self.errorMessageShakeCount)))
                            .animation(self.authenticationEnvironment.accessibilityReduceMotion ? nil : .linear(duration: 0.45), value: self.errorMessageShakeCount)
                    }

                    Spacer(minLength: 40)

                    configuration.signInAction
                        .fioriButtonStyle(BiometricPrimaryButtonStyle())
                        .frame(maxWidth: 201, minHeight: 39)
                        .onSimultaneousTapGesture {
                            guard !configuration.isDisabled, !self.authenticationEnvironment.authenticationRetriesExhausted else { return }
                            if self.authenticationEnvironment.authenticationErrorMessage?.isEmpty == false {
                                self.errorMessageShakeCount += 1
                            }
                            configuration.didSignIn?()
                        }
                        .disabled(configuration.isDisabled || self.authenticationEnvironment.authenticationRetriesExhausted)

                    if let footerContent = self.footerContent {
                        footerContent()
                            .font(.fiori(forTextStyle: .body))
                            .foregroundStyle(Color.preferredColor(.tintColor))
                            .multilineTextAlignment(.center)
                            .padding(.top, 24)
                    }
                }
                .padding(.horizontal, 32)
                .padding(.top, 16)
                .padding(.bottom, height >= 700 ? 138 : 40)
                .frame(maxWidth: 672)
                .frame(maxWidth: .infinity, minHeight: height, alignment: .top)
            }
        }
        .background(Color.preferredColor(.primaryBackground))
        .modifier(AuthenticationSkipPasscodeFooterModifier())
        .onChange(of: message) { _, newValue in
            if newValue != nil, self.authenticationEnvironment.authenticationErrorMessage?.isEmpty == false {
                self.errorMessageShakeCount += 1
            }
        }
    }
}

/// Keeps the UIKit biometric page's small rounded corners while using the standard primary colors.
private struct BiometricPrimaryButtonStyle: FioriButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        let style = FioriButtonStyleProvider.getPrimaryButtonStyle(state: configuration.state)
        let shape = RoundedRectangle(cornerRadius: 8)
        return configuration.containerView(.unspecified)
            .font(style.font)
            .foregroundStyle(style.foregroundColor)
            .tint(style.foregroundColor)
            .padding(style.padding)
            .frame(minWidth: 44, maxWidth: 201, minHeight: 39)
            .background(shape.fill(style.backgroundColor))
            .contentShape(shape)
            .clipShape(shape)
    }
}
