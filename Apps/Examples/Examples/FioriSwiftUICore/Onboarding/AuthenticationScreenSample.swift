import Combine
import FioriSwiftUICore
import SwiftUI

struct AuthenticationExamples: View {
    @State private var showsIllustratedMessage = false
    @State private var showsDynamicAuth = false
    
    var body: some View {
        List {
            NavigationLink(
                destination: AuthenticationExample(showsIllustratedMessage: self.showsIllustratedMessage))
            {
                Text("AuthenticationScreen")
            }
            
            NavigationLink(
                destination: BasicAuthenticationExample(showsIllustratedMessage: self.showsIllustratedMessage))
            {
                Text("Basic Authentication")
            }

            NavigationLink(destination: MultiUserAuthenticationExample()) {
                Text("Multi-User Authentication")
            }
            
            Button("Dynamic Authentication") {
                self.showsDynamicAuth = true
            }

            NavigationLink(
                destination: PasscodePolicyAuthenticationExample(showsIllustratedMessage: self.showsIllustratedMessage))
            {
                Text("Passcode Policy")
            }

            NavigationLink(destination: AuthenticationCapabilitiesExample()) {
                Text("Authentication Environment Options")
            }

            NavigationLink(destination: BiometricAuthenticationExample()) {
                Text("Biometric Authentication")
            }

            NavigationLink(destination: AuthenticationFlowExample()) {
                Text("Auth Flow(pw:1234)")
            }

            NavigationLink(
                destination: CreatePasscodeFlowExample(showsIllustratedMessage: self.showsIllustratedMessage))
            {
                Text("Create Passcode Flow")
            }

            NavigationLink(
                destination: CustomInputPasscodePolicyExample(showsIllustratedMessage: self.showsIllustratedMessage))
            {
                Text("Passcode Policy (Custom Input)")
            }

            Toggle(isOn: self.$showsIllustratedMessage) {
                Text("Show Illustration Message")
            }
            .tint(Color.preferredColor(.tintColor))
        }
        .navigationBarTitle("Authentication Examples", displayMode: .inline)
        .sheet(isPresented: self.$showsDynamicAuth) {
            NavigationStack {
                DynamicAuthenticationExample(showsIllustratedMessage: self.showsIllustratedMessage)
            }
        }
    }
}

struct BasicAuthenticationExample: View {
    @State var password: String = ""
    @State var name: String = ""
    @State var showsIllustratedMessage: Bool
    @State var isPresentedBanner: Bool = false
    @State private var messageType: BannerMultiMessageType = .neutral
    @State private var verifyMessage: String = "Verifying Information..."
    
    var body: some View {
        Authentication(detailImage: {
            if self.showsIllustratedMessage {
                Image(.illustration).resizable().aspectRatio(contentMode: .fit)
            }
        }, title: {
            Text("Authentication")
        }, subtitle: {
            Text("Please provide your username and password to Basic authenticate.")
        }, isDisabled: self.password.isEmpty || self.name.isEmpty) {
            print("sign in ......")
            self.isPresentedBanner = true
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                self.messageType = .negative
                self.verifyMessage = "Verify Successfully"
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                self.isPresentedBanner = false
                self.messageType = .neutral
                self.verifyMessage = "Verifying Information..."
                self.password = ""
            }
        }
        .authenticationStyle(BasicAuthenticationStyle(password: self.$password, name: self.$name))
        .bannerMessageView(isPresented: self.$isPresentedBanner,
                           pushContentDown: .constant(false),
                           icon: { EmptyView() },
                           title: self.verifyMessage,
                           bannerTapped: nil,
                           alignment: nil,
                           messageType: self.messageType)
    }
}

private struct DemoAuthenticationAccount: Identifiable {
    let id: String
    let name: String
    let detail: String
}

struct MultiUserAuthenticationExample: View {
    @State private var accounts = [
        DemoAuthenticationAccount(id: "user-1", name: "Alex Morgan", detail: "alex.morgan@example.com"),
        DemoAuthenticationAccount(id: "user-2", name: "Jamie Lee", detail: "jamie.lee@example.com"),
        DemoAuthenticationAccount(id: "user-3", name: "Taylor Chen", detail: "Employee 1042")
    ]
    @State private var selectedUserID: String? = "user-1"
    @State private var passcode = ""
    @State private var errorMessage: String?
    @State private var showsCustomAuthentication = false

    var body: some View {
        self.authentication(isCustomized: self.showsCustomAuthentication)
            .navigationTitle("Multi-User Authentication")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Toggle("Use custom Authentication", isOn: self.$showsCustomAuthentication)
                    } label: {
                        Label("Appearance", systemImage: "paintbrush")
                    }
                }
            }
    }

    private func authentication(isCustomized: Bool) -> some View {
        Authentication(
            detailImage: {
                if isCustomized {
                    HStack(spacing: 12) {
                        Image(systemName: "lock.shield.fill")
                            .font(.largeTitle)
                        VStack(alignment: .leading, spacing: 2) {
                            Text("ACME")
                                .font(.fiori(forTextStyle: .title2, weight: .bold))
                            Text("SECURE ACCESS")
                                .font(.caption)
                        }
                    }
                    .foregroundStyle(Color.preferredColor(.tintColor))
                    .padding(.vertical, 12)
                } else {
                    VStack(spacing: 8) {
                        Spacer().frame(height: 12)
                        Image("SAPLogo")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 54, height: 54)
                    }
                    .foregroundStyle(Color.preferredColor(.tintColor))
                }
            },
            title: {
                if isCustomized {
                    Text("Sign in to ACME")
                        .font(.fiori(forTextStyle: .title1, weight: .bold))
                        .foregroundStyle(Color.preferredColor(.primaryLabel))
                } else {
                    Text("Welcome Back")
                        .font(.fiori(forTextStyle: .title1, weight: .bold))
                        .foregroundStyle(Color.preferredColor(.primaryLabel))
                }
            },
            subtitle: {
                if isCustomized {
                    Text("Enter the passcode for your selected account.")
                        .font(.fiori(forTextStyle: .body))
                        .foregroundStyle(Color.preferredColor(.secondaryLabel))
                        .multilineTextAlignment(.center)
                }
            },
            authInput: {
                if isCustomized {
                    TextFieldFormView(title: "Passcode",
                                      text: self.$passcode,
                                      isSecureEnabled: true,
                                      placeholder: "Enter your passcode")
                        .textFieldFormViewStyle(AuthTextFieldStyle())
                } else {
                    TextFieldFormView(title: "",
                                      text: self.$passcode,
                                      isSecureEnabled: true,
                                      placeholder: "Passcode")
                        .textFieldFormViewStyle(AuthTextFieldStyle())
                }
            },
            signInAction: {
                if isCustomized {
                    FioriButton { _ in
                        Label("Unlock", systemImage: "lock.fill")
                    }
                } else {
                    FioriButton { _ in Text("Sign In") }
                }
            },
            isDisabled: self.selectedUserID == nil || self.passcode.isEmpty,
            didSignIn: {
                print("Signing in user: \(self.selectedUserID ?? "none")")
                self.errorMessage = "Incorrect passcode. Please try again."
            }
        )
        .onChange(of: self.passcode) { _, _ in
            self.errorMessage = nil
        }
        .authenticationStyle(self.makeMultiUserAuthenticationStyle(isCustomized: isCustomized))
    }

    private func makeMultiUserAuthenticationStyle(isCustomized: Bool) -> MultiUserAuthenticationStyle<DemoAuthenticationAccount, DemoAuthenticationAccountPickerRow> {
        let style = MultiUserAuthenticationStyle(
            accounts: self.accounts,
            selectedUserID: self.$selectedUserID,
            userName: \.name,
            userInfo: \.detail,
            searchFilter: { account, query in
                account.name.localizedCaseInsensitiveContains(query)
                    || account.detail.localizedCaseInsensitiveContains(query)
            },
            onAddUser: self.addUser,
            onForgotPasscode: { print("Start passcode reset flow") },
            errorMessageBinding: self.$errorMessage
        ) { account in
            DemoAuthenticationAccountPickerRow(account: account)
        }

        guard isCustomized else { return style }

        return style
            .withAccountProfileContent { account in
                DemoCustomAuthenticationAccountProfile(account: account)
            }
            .withSwitchUserActionContent { openPicker in
                Button(action: openPicker) {
                    Label("Choose another account", systemImage: "person.2")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
            .withForgotPasscodeActionContent { resetPasscode in
                Button("Reset passcode", action: resetPasscode)
                    .buttonStyle(.plain)
                    .foregroundStyle(Color.preferredColor(.tintColor))
            }
            .withErrorMessageContent { message in
                Label(message, systemImage: "exclamationmark.circle.fill")
                    .font(.fiori(forTextStyle: .footnote))
                    .foregroundStyle(Color.preferredColor(.negativeLabel))
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .withAddUserActionContent { addUser in
                Button(action: addUser) {
                    Label("Add account", systemImage: "person.badge.plus")
                }
            }
            .withSignInButtonStyle(FioriSecondaryButtonStyle(colorStyle: .tint, maxWidth: .infinity, minHeight: 44))
    }

    private func addUser() {
        let newAccount = DemoAuthenticationAccount(
            id: UUID().uuidString,
            name: "New User \(self.accounts.count + 1)",
            detail: "new.user@example.com"
        )
        self.accounts.append(newAccount)
        self.selectedUserID = newAccount.id
    }
}

private struct DemoAuthenticationAccountPickerRow: View {
    let account: DemoAuthenticationAccount

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "person.crop.circle.fill")
                .font(.title2)
                .foregroundStyle(Color.preferredColor(.tertiaryLabel))

            VStack(alignment: .leading, spacing: 4) {
                Text(self.account.name)
                    .font(.fiori(forTextStyle: .headline))
                Text(self.account.detail)
                    .font(.fiori(forTextStyle: .subheadline))
                    .foregroundStyle(Color.preferredColor(.secondaryLabel))
            }
        }
    }
}

private struct DemoCustomAuthenticationAccountProfile: View {
    let account: DemoAuthenticationAccount

    var body: some View {
        VStack(spacing: 8) {
            Text(self.initials)
                .font(.fiori(fixedSize: 40, weight: .medium))
                .foregroundStyle(.white)
                .frame(width: 104, height: 104)
                .background(Color.preferredColor(.tintColor), in: Circle())

            Text(self.account.name)
                .font(.fiori(forTextStyle: .title2, weight: .bold))
                .foregroundStyle(Color.preferredColor(.primaryLabel))

            Text(self.account.detail)
                .font(.fiori(forTextStyle: .footnote))
                .foregroundStyle(Color.preferredColor(.secondaryLabel))
        }
        .frame(maxWidth: .infinity)
    }

    private var initials: String {
        String(self.account.name.split(whereSeparator: \.isWhitespace).prefix(2).compactMap(\.first))
    }
}

struct DynamicAuthenticationExample: View {
    @Environment(\.dismiss) private var dismiss
    @State private var password: String = ""
    @State private var name: String = ""
    @State private var url: String = ""
    @State private var email: String = ""
    @State private var test1: String = ""
    @State private var test2: String = ""
    @State private var test3: String = ""
    var showsIllustratedMessage: Bool
    @FocusState private var testFocused: Bool
    
    var body: some View {
        Authentication(detailImage: {
            if self.showsIllustratedMessage {
                Image(.illustration).resizable().aspectRatio(contentMode: .fit)
            }
        }, title: {
            EmptyView()
        }, subtitle: {
            Text("XXXX Please provide your username and password to authenticate XXXX.")
        }, authInput: {
            VStack(spacing: 16) {
                TextFieldFormView(title: "User Name:", text: self.$password, placeholder: "Enter your name")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .titleStyle { config in
                        config.title.font(.fiori(forTextStyle: .headline, weight: .medium))
                    }
                TextFieldFormView(title: "Password:", text: self.$name, isSecureEnabled: true, placeholder: "Enter your password")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .titleStyle { config in
                        config.title.font(.fiori(forTextStyle: .headline, weight: .medium))
                    }
                TextFieldFormView(title: "URL:", text: self.$url, isSecureEnabled: false, placeholder: "URL")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .titleStyle { config in
                        config.title.font(.fiori(forTextStyle: .headline, weight: .medium))
                    }
                TextFieldFormView(title: "Email:", text: self.$email, isSecureEnabled: false, placeholder: "Email")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .titleStyle { config in
                        config.title.font(.fiori(forTextStyle: .headline, weight: .medium))
                    }
                TextFieldFormView(title: "Test 1:", text: self.$test1, isSecureEnabled: false, placeholder: "Test 1")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .titleStyle { config in
                        config.title.font(.fiori(forTextStyle: .headline, weight: .medium))
                    }
                    .focused(self.$testFocused)
                TextFieldFormView(title: "Test 2:", text: self.$test2, isSecureEnabled: false, placeholder: "Test 2")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .titleStyle { config in
                        config.title.font(.fiori(forTextStyle: .headline, weight: .medium))
                    }
                TextFieldFormView(title: "Test 3:", text: self.$test3, isSecureEnabled: false, placeholder: "Test 3")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .titleStyle { config in
                        config.title.font(.fiori(forTextStyle: .headline, weight: .medium))
                    }
            }
        }, signInAction: {
            EmptyView()
        }, isDisabled: self.password.isEmpty || self.name.isEmpty || self.url.isEmpty || self.email.isEmpty || self.test1.isEmpty || self.test2.isEmpty || self.test3.isEmpty) {
            print("sign in ......")
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                self.testFocused = true
            }
        }
        .navigationBarItems(
            leading:
            Button {
                self.dismiss()
            } label: {
                Image(systemName: "xmark")
                    .foregroundStyle(.tint)
            },
            trailing:
            Button {
                self.dismiss()
            } label: {
                Image(systemName: "checkmark")
                    .foregroundStyle(.tint)
            }
            .disabled(self.password.isEmpty || self.name.isEmpty || self.url.isEmpty || self.email.isEmpty || self.test1.isEmpty || self.test2.isEmpty || self.test3.isEmpty)
        )
    }
}

struct AuthenticationExample: View {
    @State var password: String = ""
    @State var name: String = ""
    @State var showsIllustratedMessage: Bool
    @State var isPresentedBanner: Bool = false
    @State private var messageType: BannerMultiMessageType = .neutral
    @State private var verifyMessage: String = "Verifying Information..."
    @FocusState private var nameFocused: Bool
    
    var body: some View {
        Authentication(detailImage: {
            if self.showsIllustratedMessage {
                Image(.illustration).resizable().aspectRatio(contentMode: .fit)
            }
        }, title: {
            Text("Authentication")
        }, subtitle: {
            Text("Please provide your username and password to authenticate.")
        }, authInput: {
            VStack(spacing: 16) {
                TextFieldFormView(title: "", text: self.$name, placeholder: "Enter your name")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .focused(self.$nameFocused)
                TextFieldFormView(title: "", text: self.$password, isSecureEnabled: true, placeholder: "Enter your password")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
            }
        }, isDisabled: self.password.isEmpty || self.name.isEmpty) {
            print("sign in ......")
            self.isPresentedBanner = true
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                self.messageType = .informative
                self.verifyMessage = "Verify Successfully"
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                self.isPresentedBanner = false
                self.messageType = .neutral
                self.verifyMessage = "Verifying Information..."
                self.password = ""
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                self.nameFocused = true
            }
        }
        .bannerMessageView(isPresented: self.$isPresentedBanner,
                           pushContentDown: .constant(false),
                           icon: { EmptyView() },
                           title: self.verifyMessage,
                           bannerTapped: nil,
                           alignment: nil,
                           messageType: self.messageType)
    }
}

// MARK: - Passcode Policy (single screen)

/// Demonstrates a single-screen passcode entry validated against a `FioriPasscodePolicy`.
struct PasscodePolicyAuthenticationExample: View {
    @State private var passcode: String = ""
    @State var showsIllustratedMessage: Bool

    private let policy: FioriPasscodePolicy = {
        var policy = FioriPasscodePolicy(minLength: 8, hasDigit: true, hasUpper: true, hasSpecial: true, minUniqueChars: 4)
        policy.addPasscodeRule(FioriPasscodeRule(displayName: "At least 2 lowercase letters", isDisplayed: true) { passcode in
            passcode.unicodeScalars.filter { CharacterSet.lowercaseLetters.contains($0) }.count >= 2
        })
        return policy
    }()

    var body: some View {
        Authentication(detailImage: {
            if self.showsIllustratedMessage {
                Image(.illustration).resizable().aspectRatio(contentMode: .fit)
            }
        }, title: {
            Text("Create Passcode")
        }, subtitle: {
            Text("Your passcode must meet the requirements below.")
        }, isDisabled: !self.policy.validate(passcode: self.passcode)) {
            print("passcode accepted ......")
        }
        .authenticationStyle(PasscodePolicyAuthenticationStyle(passcode: self.$passcode, policy: self.policy))
        .navigationBarTitle("Passcode Policy", displayMode: .inline)
    }
}

// MARK: - Authentication environment options

/// The example application provides failed-attempt results through EnvironmentValues.
struct AuthenticationCapabilitiesExample: View {
    @Environment(\.dismiss) private var dismiss
    @State private var passcode = ""
    @State private var attemptsRemaining = 3
    @State private var errorMessage: String?
    @State private var showsSkipPasscode = true

    private let policy = FioriPasscodePolicy(minLength: 4, isDigitsOnly: true)

    var body: some View {
        Authentication(
            title: { Text("Sign In with Passcode") },
            subtitle: { Text("Enter your four-digit passcode.") },
            isDisabled: !self.policy.validate(passcode: self.passcode)
        ) {
            self.rejectPasscodeForDemo()
        }
        .authenticationStyle(PasscodePolicyAuthenticationStyle(passcode: self.$passcode, policy: self.policy))
        .authenticationRetryLimit(3)
        .authenticationAttemptsRemaining(self.attemptsRemaining)
        .authenticationErrorMessage(self.errorMessage)
        .authenticationNoPasscodeRequired(self.showsSkipPasscode) { self.dismiss() }
        .authenticationIsLocalizingDigitsToLatin()
        .onChange(of: self.passcode) { _, _ in
            if self.attemptsRemaining > 0 {
                self.errorMessage = nil
            }
        }
        .navigationBarTitle("Authentication Environment", displayMode: .inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Toggle("Show Skip Passcode", isOn: self.$showsSkipPasscode)
                } label: {
                    Label("Example Options", systemImage: "slider.horizontal.3")
                }
            }
        }
    }

    private func rejectPasscodeForDemo() {
        guard self.attemptsRemaining > 0 else { return }
        self.attemptsRemaining -= 1
        self.errorMessage = "The passcode was not accepted."
    }
}

/// Opens the biometric enablement page directly, using the same application flow as the full example.
struct BiometricAuthenticationExample: View {
    var body: some View {
        AuthenticationFlowExample(startsWithBiometricEnablement: true)
    }
}

// MARK: - Create Passcode Flow (two steps: create -> confirm)

/// Demonstrates a two-step "create passcode" flow using `PasscodePolicyAuthenticationStyle`:
/// 1. `CreatePasscodeView` — enter a new passcode that must satisfy the policy.
/// 2. `ConfirmPasscodeView` — re-enter the passcode; it must match the one from step 1.
struct CreatePasscodeFlowExample: View {
    @State var showsIllustratedMessage: Bool

    /// The policy for the "create" step.
    private let policy: FioriPasscodePolicy = {
        var policy = FioriPasscodePolicy(minLength: 8, hasDigit: true, hasUpper: true, hasSpecial: true, minUniqueChars: 4)
        policy.addPasscodeRule(FioriPasscodeRule(displayName: "At least 2 lowercase letters", isDisplayed: true) { passcode in
            passcode.unicodeScalars.filter { CharacterSet.lowercaseLetters.contains($0) }.count >= 2
        })
        return policy
    }()

    var body: some View {
        CreatePasscodeView(policy: self.policy, showsIllustratedMessage: self.showsIllustratedMessage)
    }
}

/// Step 1: enter a new passcode that satisfies the policy, then continue to confirmation.
struct CreatePasscodeView: View {
    let policy: FioriPasscodePolicy
    var showsIllustratedMessage: Bool

    @State private var passcode: String = ""
    @State private var showsConfirm: Bool = false

    var body: some View {
        Authentication(detailImage: {
            if self.showsIllustratedMessage {
                Image(.illustration).resizable().aspectRatio(contentMode: .fit)
            }
        }, title: {
            Text("Create Passcode")
        }, subtitle: {
            Text("Your passcode must meet the requirements below.")
        }, signInAction: {
            FioriButton { _ in Text("Next") }
        }, isDisabled: !self.policy.validate(passcode: self.passcode)) {
            self.showsConfirm = true
        }
        .authenticationStyle(PasscodePolicyAuthenticationStyle(passcode: self.$passcode, policy: self.policy))
        .navigationBarTitle("Create Passcode", displayMode: .inline)
        .navigationDestination(isPresented: self.$showsConfirm) {
            ConfirmPasscodeView(originalPasscode: self.passcode, showsIllustratedMessage: self.showsIllustratedMessage)
        }
    }
}

/// Step 2: re-enter the passcode; it must match the one created in step 1.
struct ConfirmPasscodeView: View {
    let originalPasscode: String
    var showsIllustratedMessage: Bool

    @Environment(\.dismiss) private var dismiss
    @State private var passcode: String = ""
    @State private var isPresentedBanner: Bool = false

    /// A policy whose single displayed requirement is "matches the original passcode".
    private var confirmPolicy: FioriPasscodePolicy {
        var policy = FioriPasscodePolicy(minLength: 0)
        let original = self.originalPasscode
        policy.addPasscodeRule(FioriPasscodeRule(displayName: "Matches the passcode above", isDisplayed: true) { passcode in
            !passcode.isEmpty && passcode == original
        })
        return policy
    }

    var body: some View {
        Authentication(detailImage: {
            if self.showsIllustratedMessage {
                Image(.illustration).resizable().aspectRatio(contentMode: .fit)
            }
        }, title: {
            Text("Confirm Passcode")
        }, subtitle: {
            Text("Re-enter your passcode to confirm.")
        }, signInAction: {
            FioriButton { _ in Text("Done") }
        }, isDisabled: !self.confirmPolicy.validate(passcode: self.passcode)) {
            print("passcode created ......")
            self.isPresentedBanner = true
        }
        .authenticationStyle(PasscodePolicyAuthenticationStyle(passcode: self.$passcode, policy: self.confirmPolicy))
        .navigationBarTitle("Confirm Passcode", displayMode: .inline)
        .bannerMessageView(isPresented: self.$isPresentedBanner,
                           pushContentDown: .constant(false),
                           icon: { EmptyView() },
                           title: "Passcode created successfully",
                           bannerTapped: nil,
                           alignment: nil,
                           messageType: .positive)
    }
}

// MARK: - Passcode Policy with custom authInput

/// Demonstrates supplying a custom `authInput` (multiple fields / custom styles) while still
/// letting `PasscodePolicyAuthenticationStyle` append the live requirement checklist below it.
/// The custom passcode field and the style share the same `passcode` binding, so the checklist
/// updates as the user types.
struct CustomInputPasscodePolicyExample: View {
    @State private var name: String = ""
    @State private var passcode: String = ""
    @State var showsIllustratedMessage: Bool

    private let policy = FioriPasscodePolicy(minLength: 8, hasDigit: true, hasUpper: true, hasSpecial: true, minUniqueChars: 4)

    var body: some View {
        Authentication(detailImage: {
            if self.showsIllustratedMessage {
                Image(.illustration).resizable().aspectRatio(contentMode: .fit)
            }
        }, title: {
            Text("Create Passcode")
        }, subtitle: {
            Text("Custom fields with an appended requirement checklist.")
        }, authInput: {
            VStack(spacing: 16) {
                TextFieldFormView(title: "User Name:", text: self.$name, placeholder: "Enter your name")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .titleStyle { config in
                        config.title.font(.fiori(forTextStyle: .headline, weight: .medium))
                    }
                TextFieldFormView(title: "Passcode:", text: self.$passcode, isSecureEnabled: true, placeholder: "Enter your passcode")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
                    .titleStyle { config in
                        config.title.font(.fiori(forTextStyle: .headline, weight: .medium))
                    }
            }
        }, isDisabled: self.name.isEmpty || !self.policy.validate(passcode: self.passcode)) {
            print("passcode accepted ......")
        }
        .authenticationStyle(PasscodePolicyAuthenticationStyle(passcode: self.$passcode, policy: self.policy))
        .navigationBarTitle("Custom Input", displayMode: .inline)
    }
}
