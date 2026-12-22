import FioriThemeManager
import Foundation
import SwiftUI

struct AuthenticationErrorShakeEffect: GeometryEffect {
    var animatableData: CGFloat

    func effectValue(size: CGSize) -> ProjectionTransform {
        let offset = 8 * sin(self.animatableData * .pi * 6)
        return ProjectionTransform(CGAffineTransform(translationX: offset, y: 0))
    }
}

/// An authentication style that presents the selected account and account actions on the login screen.
///
/// The account collection and selected account are owned by the caller. The account picker uses
/// `ListPickerDestination`; the caller handles authentication and any add-user onboarding flow.
/// Use this style inside a `NavigationStack`.
///
/// The default Fiori layout can be customized by replacing only the MultiUser-specific content:
///
/// ```swift
/// MultiUserAuthenticationStyle(
///     accounts: accounts,
///     selectedUserID: $selectedUserID,
///     userName: \.name,
///     rowContent: { Text($0.name) }
/// )
/// .withAccountProfileContent { account in
///     CustomAccountProfile(account: account)
/// }
/// .withSwitchUserActionContent { openPicker in
///     Button("Choose another account", action: openPicker)
/// }
/// ```
public struct MultiUserAuthenticationStyle<Account: Identifiable, RowContent: View>: AuthenticationStyle where Account.ID: Hashable {
    @Environment(\.self) private var authenticationEnvironment
    private let accounts: [Account]
    @Binding private var selectedUserID: Account.ID?
    private let userName: (Account) -> String
    private let userInfo: ((Account) -> String?)?
    private let userImage: ((Account) -> Image?)?
    private let searchFilter: ((Account, String) -> Bool)?
    private let searchPrompt: String
    private let onAddUser: (() -> Void)?
    private let onForgotPasscode: (() -> Void)?
    @Binding private var errorMessage: String?
    private let userImageSize: CGFloat = 90
    private var accountProfileContent: ((Account) -> AnyView)?
    private var switchUserActionContent: ((@escaping () -> Void) -> AnyView)?
    private var forgotPasscodeActionContent: ((@escaping () -> Void) -> AnyView)?
    private var errorMessageContent: ((String) -> AnyView)?
    private var addUserActionContent: ((@escaping () -> Void) -> AnyView)?
    private var signInButtonStyle: AnyFioriButtonStyle?
    private let rowContent: (Account) -> RowContent

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @State private var isUserPickerPresented = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var errorMessageShakeCount = 0

    /// Creates a multi-user authentication style.
    ///
    /// - Parameters:
    ///   - accounts: The onboarded accounts available on this device.
    ///   - selectedUserID: A binding to the account used for authentication.
    ///   - userName: Returns the display name shown for the selected account.
    ///   - userInfo: Returns optional secondary information, such as an email address or employee ID.
    ///   - userImage: Returns an optional account image. Name initials are shown when no image is provided.
    ///   - searchPrompt: An optional placeholder for the account picker search field. Defaults to a localized string.
    ///   - searchFilter: Filters accounts for a search query. If omitted, `userName` is searched case-insensitively.
    ///   - onAddUser: Called when the user taps Add User in the picker. The caller owns onboarding and updates
    ///     `accounts` and `selectedUserID` when it completes.
    ///   - onForgotPasscode: Called when the user taps Forgot Passcode.
    ///   - errorMessage: Optional authentication error text shown below the input area.
    ///   - errorMessageBinding: A binding for updating the authentication error after sign-in validation.
    ///   - rowContent: Builds a row for an account in the picker.
    public init(
        accounts: [Account],
        selectedUserID: Binding<Account.ID?>,
        userName: @escaping (Account) -> String,
        userInfo: ((Account) -> String?)? = nil,
        userImage: ((Account) -> Image?)? = nil,
        searchPrompt: String? = nil,
        searchFilter: ((Account, String) -> Bool)? = nil,
        onAddUser: (() -> Void)? = nil,
        onForgotPasscode: (() -> Void)? = nil,
        errorMessage: String? = nil,
        errorMessageBinding: Binding<String?>? = nil,
        @ViewBuilder rowContent: @escaping (Account) -> RowContent
    ) {
        self.accounts = accounts
        self._selectedUserID = selectedUserID
        self.userName = userName
        self.userInfo = userInfo
        self.userImage = userImage
        self.searchPrompt = searchPrompt ?? "Search users on this device".localizedFioriString()
        self.searchFilter = searchFilter
        self.onAddUser = onAddUser
        self.onForgotPasscode = onForgotPasscode
        self._errorMessage = errorMessageBinding ?? .constant(errorMessage)
        self.rowContent = rowContent
    }

    /// Replaces the default avatar, name, and user-info presentation.
    public func withAccountProfileContent(
        @ViewBuilder _ content: @escaping (Account) -> some View
    ) -> Self {
        var style = self
        style.accountProfileContent = { account in AnyView(content(account)) }
        return style
    }

    /// Replaces the Switch or Add User button. Call the supplied action to open the account picker.
    public func withSwitchUserActionContent(
        @ViewBuilder _ content: @escaping (@escaping () -> Void) -> some View
    ) -> Self {
        var style = self
        style.switchUserActionContent = { action in AnyView(content(action)) }
        return style
    }

    /// Replaces the Forgot Passcode button while preserving its action.
    public func withForgotPasscodeActionContent(
        @ViewBuilder _ content: @escaping (@escaping () -> Void) -> some View
    ) -> Self {
        var style = self
        style.forgotPasscodeActionContent = { action in AnyView(content(action)) }
        return style
    }

    /// Replaces the default error-message presentation. The error text is passed to the view builder.
    public func withErrorMessageContent(
        @ViewBuilder _ content: @escaping (String) -> some View
    ) -> Self {
        var style = self
        style.errorMessageContent = { message in AnyView(content(message)) }
        return style
    }

    /// Replaces the Add User toolbar button while preserving its action.
    public func withAddUserActionContent(
        @ViewBuilder _ content: @escaping (@escaping () -> Void) -> some View
    ) -> Self {
        var style = self
        style.addUserActionContent = { action in AnyView(content(action)) }
        return style
    }

    /// Replaces the default full-width primary style used by the sign-in Fiori button.
    /// This lets applications match the authentication screen to their own button design.
    public func withSignInButtonStyle(_ style: some FioriButtonStyle) -> Self {
        var copy = self
        copy.signInButtonStyle = AnyFioriButtonStyle(style)
        return copy
    }

    public func makeBody(_ configuration: AuthenticationConfiguration) -> some View {
        GeometryReader { proxy in
            ScrollView {
                VStack(spacing: 0) {
                    configuration.detailImage
                        .padding(.top, self.logoTopPadding(for: proxy.size))

                    configuration.title
                        .padding(.top, 22)

                    if !configuration.subtitle.isEmpty {
                        configuration.subtitle
                            .padding(.top, 8)
                    }

                    self.accountProfile
                        .padding(.top, 24)

                    configuration.authInput
                        .padding(.top, 24)

                    if let errorMessage = self.authenticationMessage {
                        self.errorMessageView(errorMessage)
                            .padding(.top, 8)
                    }

                    self.actions(configuration)
                }
                .padding(.horizontal, self.horizontalPadding(for: proxy.size.width))
                .frame(maxWidth: self.horizontalSizeClass == .regular ? 452 : 480)
                .frame(maxWidth: .infinity)
                .frame(minHeight: proxy.size.height, alignment: .top)
            }
            .scrollDismissesKeyboard(.interactively)
            .background(Color.preferredColor(.primaryBackground))
        }
        .modifier(AuthenticationSkipPasscodeFooterModifier())
        .navigationDestination(isPresented: self.$isUserPickerPresented) {
            self.userPickerDestination
        }
        .onChange(of: self.authenticationMessage) { _, newValue in
            guard newValue != nil, self.hasAuthenticationError else { return }
            self.errorMessageShakeCount += 1
        }
        .background(Color.preferredColor(.primaryBackground))
    }

    private var selectedAccount: Account? {
        guard let selectedUserID = self.selectedUserID else { return nil }
        return self.accounts.first(where: { $0.id == selectedUserID })
    }

    private var authenticationMessage: String? {
        self.authenticationEnvironment.authenticationMessage(errorMessage: self.errorMessage)
    }

    private var hasAuthenticationError: Bool {
        self.errorMessage?.isEmpty == false || self.authenticationEnvironment.authenticationErrorMessage?.isEmpty == false
    }

    private var selectedAccountName: String {
        guard let selectedAccount = self.selectedAccount else {
            return "Select User".localizedFioriString()
        }
        return self.userName(selectedAccount)
    }

    @ViewBuilder
    private var accountProfile: some View {
        if let selectedAccount = self.selectedAccount, let accountProfileContent = self.accountProfileContent {
            accountProfileContent(selectedAccount)
        } else {
            self.defaultAccountProfile
        }
    }

    private var defaultAccountProfile: some View {
        VStack(spacing: 0) {
            self.profileImage
                .padding(.bottom, 8)

            Text(self.selectedAccountName)
                .font(.fiori(forTextStyle: .title2))
                .foregroundStyle(Color.preferredColor(.secondaryLabel))
                .multilineTextAlignment(.center)
                .lineLimit(1)

            if let selectedAccount = self.selectedAccount,
               let info = self.userInfo?(selectedAccount),
               !info.isEmpty
            {
                Text(info)
                    .font(.fiori(forTextStyle: .headline))
                    .foregroundStyle(Color.preferredColor(.secondaryLabel))
                    .multilineTextAlignment(.center)
                    .lineLimit(1)
            }
        }
        .frame(maxWidth: .infinity)
    }

    @ViewBuilder
    private var profileImage: some View {
        Group {
            if let selectedAccount = self.selectedAccount,
               let image = self.userImage?(selectedAccount)
            {
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: self.userImageSize, height: self.userImageSize)
                    .clipped()
            } else if self.selectedAccount != nil {
                Text(self.initials(from: self.selectedAccountName))
                    .font(.fiori(fixedSize: self.userImageSize * 0.4, weight: .light))
                    .foregroundStyle(Color.preferredColor(.secondaryGroupedBackground))
                    .frame(width: self.userImageSize, height: self.userImageSize)
            } else {
                Image(systemName: "person.fill")
                    .font(.system(size: self.userImageSize * 0.4, weight: .light))
                    .foregroundStyle(Color.preferredColor(.secondaryGroupedBackground))
                    .frame(width: self.userImageSize, height: self.userImageSize)
            }
        }
        .background(Color.preferredColor(.quaternaryLabel))
        .clipShape(Circle())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(self.selectedAccountName)
    }

    private func initials(from name: String) -> String {
        String(name.split(whereSeparator: \.isWhitespace).prefix(2).compactMap(\.first))
    }

    @ViewBuilder
    private func actions(_ configuration: AuthenticationConfiguration) -> some View {
        if self.horizontalSizeClass == .regular {
            HStack(spacing: 10) {
                self.signInButton(configuration)
                self.switchUserButton
            }
            .padding(.top, self.authenticationMessage == nil ? 20 : 16)

            self.forgotPasscodeButton
        } else {
            self.signInButton(configuration)
                .padding(.top, self.authenticationMessage == nil ? 20 : 16)

            self.forgotPasscodeButton

            self.switchUserButton
                .padding(.top, 16)
        }
    }

    private func signInButton(_ configuration: AuthenticationConfiguration) -> some View {
        configuration.signInAction
            .fioriButtonStyle(self.signInButtonStyle ?? AnyFioriButtonStyle(FioriPrimaryButtonStyle(.infinity, minHeight: 39)))
            .frame(maxWidth: .infinity, minHeight: 39)
            .onSimultaneousTapGesture {
                guard !configuration.isDisabled, !self.authenticationEnvironment.authenticationRetriesExhausted else { return }
                if self.hasAuthenticationError {
                    self.errorMessageShakeCount += 1
                }
                configuration.didSignIn?()
            }
            .disabled(configuration.isDisabled || self.authenticationEnvironment.authenticationRetriesExhausted)
    }

    @ViewBuilder
    private var switchUserButton: some View {
        if let switchUserActionContent = self.switchUserActionContent {
            switchUserActionContent {
                self.isUserPickerPresented = true
            }
        } else {
            FioriButton(action: { _ in
                self.isUserPickerPresented = true
            }) { _ in
                Text("Switch or Add User".localizedFioriString())
            }
            .fioriButtonStyle(FioriSecondaryButtonStyle(colorStyle: .normal, maxWidth: .infinity, minHeight: 39))
        }
    }

    @ViewBuilder
    private var forgotPasscodeButton: some View {
        if let onForgotPasscode = self.onForgotPasscode {
            if let forgotPasscodeActionContent = self.forgotPasscodeActionContent {
                forgotPasscodeActionContent(onForgotPasscode)
                    .padding(.top, 8)
            } else {
                Button("Forgot passcode?".localizedFioriString(), action: onForgotPasscode)
                    .font(.fiori(forTextStyle: .footnote))
                    .foregroundStyle(Color.preferredColor(.tintColor))
                    .buttonStyle(.plain)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 8)
            }
        }
    }

    @ViewBuilder
    private func errorMessageView(_ message: String) -> some View {
        Group {
            if let errorMessageContent = self.errorMessageContent {
                errorMessageContent(message)
            } else {
                Text(message)
                    .font(.fiori(forTextStyle: .footnote))
                    .foregroundStyle(Color.preferredColor(.secondaryLabel))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }
        }
        .modifier(AuthenticationErrorShakeEffect(animatableData: self.reduceMotion ? 0 : CGFloat(self.errorMessageShakeCount)))
        .animation(self.reduceMotion ? nil : .linear(duration: 0.45), value: self.errorMessageShakeCount)
    }

    private var userPickerDestination: some View {
        let filter = self.searchFilter ?? { account, query in
            self.userName(account).localizedCaseInsensitiveContains(query)
        }

        return ListPickerDestination(
            self.accounts,
            id: \.id,
            selection: self.pickerSelection,
            searchPrompt: self.searchPrompt,
            searchFilter: filter,
            rowContent: self.rowContent
        )
        .navigationTitle("Switch or Add User".localizedFioriString())
        .toolbar(.visible, for: .navigationBar)
        .toolbar {
            if let onAddUser = self.onAddUser {
                ToolbarItem(placement: .topBarTrailing) {
                    if let addUserActionContent = self.addUserActionContent {
                        addUserActionContent(onAddUser)
                    } else {
                        Button(action: onAddUser) {
                            Image(systemName: "person.badge.plus")
                        }
                        .accessibilityLabel("Add User".localizedFioriString())
                    }
                }
            }
        }
        .autoDismissDestination()
    }

    /// The optional ListPicker binding normally allows the selected row to be deselected.
    /// Keep the current account selected when a user taps that row again.
    private var pickerSelection: Binding<Account.ID?> {
        Binding(
            get: { self.selectedUserID },
            set: { newValue in
                guard let newValue else { return }
                self.selectedUserID = newValue
            }
        )
    }

    private func logoTopPadding(for size: CGSize) -> CGFloat {
        guard self.horizontalSizeClass == .regular else { return 0 }
        return size.width > size.height ? 44 : 88
    }

    private func horizontalPadding(for width: CGFloat) -> CGFloat {
        if self.horizontalSizeClass == .regular { return 32 }
        return width < 375 ? 16 : 32
    }
}
