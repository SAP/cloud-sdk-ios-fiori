import FioriSwiftUICore
import FioriThemeManager
import LocalAuthentication
import Security
import SwiftUI

/// Application-owned flow combining existing Authentication styles.
/// Accounts and passcodes are demo data; protected Keychain entries are removed on exit.
struct AuthenticationFlowExample: View {
    private enum Step: String {
        case users = "Choose Account"
        case account = "Add Account"
        case create = "Create Passcode"
        case confirm = "Confirm Passcode"
        case enableBiometrics = "Enable Biometrics"
        case biometric = "Biometric Sign In"
        case passcode = "Passcode Sign In"
        case signedIn = "Signed In"
    }

    private struct Account: Identifiable {
        let id: String
        var name: String
        var passcode: String?
        var usesBiometrics = false
    }

    @Environment(\.dismiss) private var dismiss
    @State private var step: Step = .users
    @State private var accounts = [
        Account(id: "alex", name: "Alex Morgan", passcode: "1234"),
        Account(id: "jamie", name: "Jamie Chen", passcode: "1234")
    ]
    @State private var selectedUserID: String? = "alex"
    @State private var pendingAccount: Account?
    @State private var name = ""
    @State private var password = ""
    @State private var passcode = ""
    @State private var createdPasscode = ""
    @State private var attemptsRemaining = 3
    @State private var errorMessage: String?
    @State private var isAuthenticating = false
    @State private var authenticationContext: LAContext?
    @State private var authenticationTask: Task<Void, Never>?
    @State private var store = AuthenticationFlowPasscodeStore()
    @State private var returnsToSignedIn = false
    @State private var allowsSkippingBiometrics = false
    @State private var authenticatesWhenEnabling = false

    private let policy: FioriPasscodePolicy = {
        var policy = FioriPasscodePolicy(minLength: 4, isDigitsOnly: true)
        policy.addPasscodeRule(FioriPasscodeRule(displayName: "Exactly 4 digits", isDisplayed: true) { $0.count == 4 })
        return policy
    }()

    init(startsWithBiometricEnablement: Bool = false) {
        self._step = State(initialValue: startsWithBiometricEnablement ? .enableBiometrics : .users)
    }

    private var navigationTitle: String {
        self.step == .enableBiometrics || self.step == .biometric ? self.biometry.name : self.step.rawValue
    }

    private var selectedAccount: Account? {
        self.pendingAccount ?? self.accounts.first { $0.id == self.selectedUserID }
    }

    private var biometry: (name: String, symbol: String) {
        let context = LAContext()
        _ = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil)
        switch context.biometryType {
        case .touchID: return ("Touch ID", "touchid")
        case .faceID: return ("Face ID", "faceid")
        default: return ("Biometric ID", "faceid")
        }
    }

    private var learnMoreURL: URL {
        URL(string: self.biometry.symbol == "touchid"
            ? "https://support.apple.com/en-us/HT201371"
            : "https://support.apple.com/en-us/HT208108")!
    }

    var body: some View {
        self.page
            .id(self.step)
            .authenticationErrorMessage(self.errorMessage)
            .authenticationIsLocalizingDigitsToLatin()
            .background(Color.preferredColor(.primaryBackground))
            .navigationTitle(self.navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close", systemImage: "xmark", action: self.close)
                }
                ToolbarItem(placement: .topBarLeading) {
                    Button("Back", systemImage: "chevron.left", action: self.goBack)
                        .disabled(self.isAuthenticating)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Toggle("Allow Not Now", isOn: self.$allowsSkippingBiometrics)
                        Toggle("Authenticate When Enabling", isOn: self.$authenticatesWhenEnabling)
                    } label: {
                        Label("Example Options", systemImage: "slider.horizontal.3")
                    }
                    .disabled(self.isAuthenticating)
                }
            }
            .onChange(of: self.selectedUserID) { _, _ in
                self.errorMessage = nil
                self.passcode = ""
                self.attemptsRemaining = 3
            }
            .onChange(of: self.passcode) { _, _ in
                if self.attemptsRemaining > 0 { self.errorMessage = nil }
            }
            .onDisappear {
                self.authenticationTask?.cancel()
                self.authenticationContext?.invalidate()
            }
    }

    @ViewBuilder
    private var page: some View {
        switch self.step {
        case .users: self.userSelection
        case .account: self.addAccount
        case .create, .confirm: self.passcodeSetup
        case .enableBiometrics, .biometric: self.biometricPage
        case .passcode: self.passcodeSignIn
        case .signedIn: self.signedInPage
        }
    }

    private var userSelection: some View {
        Authentication(
            title: { Text("Welcome Back") },
            subtitle: { Text("Select an account to continue. Demo accounts use passcode 1234.") },
            signInAction: { FioriButton { _ in Text("Continue") } },
            isDisabled: self.selectedAccount == nil
        ) {
            self.move(to: self.selectedAccount?.usesBiometrics == true ? .biometric : .passcode)
        }
        .authenticationStyle(MultiUserAuthenticationStyle(
            accounts: self.accounts,
            selectedUserID: self.$selectedUserID,
            userName: \.name,
            onAddUser: {
                self.pendingAccount = nil
                self.name = ""
                self.password = ""
                self.move(to: .account)
            }
        ) { account in
            Label(account.name, systemImage: "person.crop.circle")
        })
    }

    private var addAccount: some View {
        Authentication(
            title: { Text("Add Account") },
            subtitle: { Text("Use any username and password to explore this demo.") },
            signInAction: { FioriButton { _ in Text("Continue") } },
            isDisabled: self.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || self.password.isEmpty
        ) {
            let account = Account(id: UUID().uuidString, name: self.name.trimmingCharacters(in: .whitespacesAndNewlines))
            self.pendingAccount = account
            self.password = ""
            self.createdPasscode = ""
            self.returnsToSignedIn = false
            self.move(to: .create)
        }
        .authenticationStyle(BasicAuthenticationStyle(password: self.$password, name: self.$name))
    }

    private var passcodeSetup: some View {
        Authentication(
            title: { Text(self.step == .create ? "Create Passcode" : "Confirm Passcode") },
            subtitle: { Text(self.step == .create ? "Choose a four-digit passcode for your account." : "Enter the same passcode again.") },
            signInAction: { FioriButton { _ in Text("Continue") } },
            isDisabled: !self.policy.validate(passcode: self.passcode)
        ) {
            if self.step == .create {
                self.createdPasscode = self.passcode
                self.move(to: .confirm)
            } else if self.passcode == self.createdPasscode {
                self.updateSelectedAccount { $0.passcode = self.createdPasscode }
                if let account = self.pendingAccount {
                    self.accounts.append(account)
                    self.selectedUserID = account.id
                    self.pendingAccount = nil
                } else if let id = self.selectedUserID {
                    self.store.remove(userID: id)
                    self.updateSelectedAccount { $0.usesBiometrics = false }
                }
                self.createdPasscode = ""
                let context = LAContext()
                self.move(to: context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil) ? .enableBiometrics : .signedIn)
            } else {
                self.errorMessage = "The passcodes do not match. Try again."
            }
        }
        .authenticationStyle(PasscodePolicyAuthenticationStyle(passcode: self.$passcode, policy: self.policy))
    }

    private var biometricPage: some View {
        let isEnabling = self.step == .enableBiometrics
        return Authentication(
            title: { EmptyView() },
            subtitle: {
                Text(isEnabling
                    ? "Please enable \(self.biometry.name) for fast and secure access."
                    : "Welcome back, \(self.selectedAccount?.name ?? "").")
            },
            authInput: {
                VStack(spacing: 20) {
                    if isEnabling {
                        Text("If \(self.biometry.name) is deactivated, you will be asked for your device passcode.")
                    }
                    if self.isAuthenticating {
                        ProgressView("Authenticating…")
                    }
                }
                .frame(maxWidth: .infinity)
            },
            signInAction: {
                FioriButton { _ in
                    Text(isEnabling ? "Enable" : "Sign In")
                        .font(.fiori(forTextStyle: .body))
                }
            },
            isDisabled: self.isAuthenticating
        ) {
            self.authenticateBiometrics(enabling: isEnabling)
        }
        .authenticationStyle(BiometricAuthenticationStyle(symbolName: self.biometry.symbol)
            .withFooterContent {
                VStack(spacing: 20) {
                    Link("Learn more about \(self.biometry.name)", destination: self.learnMoreURL)
                    if !isEnabling || self.allowsSkippingBiometrics {
                        Button(isEnabling ? "Not Now" : "Use Passcode") {
                            self.move(to: isEnabling ? .signedIn : .passcode)
                        }
                        .buttonStyle(.plain)
                        .disabled(self.isAuthenticating)
                    }
                }
            })
    }

    private var passcodeSignIn: some View {
        Authentication(
            title: { Text("Sign In with Passcode") },
            subtitle: { Text("Enter the passcode for \(self.selectedAccount?.name ?? "your account").") },
            authInput: {
                TextFieldFormView(title: "", text: self.$passcode, isSecureEnabled: true, placeholder: "Passcode")
                    .textFieldFormViewStyle(AuthTextFieldStyle())
            },
            isDisabled: self.passcode.isEmpty
        ) {
            if self.passcode == self.selectedAccount?.passcode {
                self.move(to: .signedIn)
            } else {
                self.attemptsRemaining = max(0, self.attemptsRemaining - 1)
                self.errorMessage = "Incorrect passcode. Try again."
            }
        }
        .authenticationStyle(.fiori)
        .authenticationRetryLimit(3)
        .authenticationAttemptsRemaining(self.attemptsRemaining)
    }

    private var signedInPage: some View {
        Authentication(
            title: { Text("You're Signed In") },
            subtitle: { Text("Welcome, \(self.selectedAccount?.name ?? "").") },
            authInput: {
                VStack(spacing: 20) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(Color.preferredColor(.positiveLabel))
                    if self.selectedAccount?.usesBiometrics != true {
                        Button("Enable \(self.biometry.name)") {
                            self.returnsToSignedIn = true
                            self.move(to: .enableBiometrics)
                        }
                        .buttonStyle(.bordered)
                    }
                    Button("Create a New Passcode") {
                        self.returnsToSignedIn = true
                        self.move(to: .create)
                    }
                    .buttonStyle(.bordered)
                }
                .frame(maxWidth: .infinity)
            },
            signInAction: { FioriButton { _ in Text("Sign Out") } },
            isDisabled: false
        ) {
            self.move(to: .users)
        }
        .authenticationStyle(.fiori)
    }

    private func move(to nextStep: Step) {
        if nextStep == .users { self.pendingAccount = nil }
        self.errorMessage = nil
        self.passcode = ""
        self.step = nextStep
    }

    private func goBack() {
        switch self.step {
        case .users: self.close()
        case .confirm: self.move(to: .create)
        case .create: self.move(to: self.returnsToSignedIn ? .signedIn : .account)
        case .enableBiometrics: self.move(to: .signedIn)
        case .biometric, .passcode, .signedIn, .account: self.move(to: .users)
        }
    }

    private func close() {
        self.authenticationTask?.cancel()
        self.authenticationContext?.invalidate()
        self.store.removeAll()
        self.dismiss()
    }

    private func updateSelectedAccount(_ update: (inout Account) -> Void) {
        if var account = self.pendingAccount {
            update(&account)
            self.pendingAccount = account
            return
        }
        guard let index = self.accounts.firstIndex(where: { $0.id == self.selectedUserID }) else { return }
        update(&self.accounts[index])
    }

    private func authenticateBiometrics(enabling: Bool) {
        guard !self.isAuthenticating, let account = self.selectedAccount, let savedPasscode = account.passcode else { return }
        let context = LAContext()
        if enabling, !context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil) {
            self.move(to: .signedIn)
            return
        }
        if enabling { context.localizedFallbackTitle = "" }
        self.authenticationContext = context
        self.isAuthenticating = true
        self.errorMessage = nil
        let store = self.store
        self.authenticationTask = Task { @MainActor in
            defer {
                self.isAuthenticating = false
                self.authenticationContext = nil
                context.invalidate()
            }
            do {
                if enabling {
                    if self.authenticatesWhenEnabling {
                        let authenticated = try await context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: "Enable biometric sign-in for \(account.name).")
                        guard authenticated else {
                            self.move(to: .signedIn)
                            return
                        }
                    }
                    guard !Task.isCancelled else { return }
                    try store.save(savedPasscode, userID: account.id)
                    self.updateSelectedAccount { $0.usesBiometrics = true }
                } else {
                    // Reading the protected item presents the system authentication prompt.
                    let recoveredPasscode = try await Task.detached {
                        try store.load(userID: account.id, context: context)
                    }.value
                    guard !Task.isCancelled else { return }
                    guard recoveredPasscode == account.passcode else {
                        self.move(to: .passcode)
                        self.errorMessage = "The saved passcode is no longer valid. Sign in with your passcode."
                        return
                    }
                }
                self.move(to: .signedIn)
            } catch {
                guard !Task.isCancelled else { return }
                if enabling, error is LAError {
                    // UIKit completes passcode setup without biometrics when enablement authentication fails.
                    self.move(to: .signedIn)
                    return
                }
                if !enabling { self.move(to: .passcode) }
                let wasCancelled = (error as? LAError)?.code == .userCancel || (error as? AuthenticationFlowPasscodeStore.StoreError)?.status == errSecUserCanceled
                if !wasCancelled { self.errorMessage = error.localizedDescription }
            }
        }
    }
}

/// Example-only storage. Specify accessGroup only when the host app has matching entitlements.
private final class AuthenticationFlowPasscodeStore: Sendable {
    struct StoreError: LocalizedError {
        let status: OSStatus
        var errorDescription: String? {
            SecCopyErrorMessageString(self.status, nil) as String? ?? "The saved passcode could not be accessed."
        }
    }

    private let service = "com.sap.fiori.examples.authentication.\(UUID().uuidString)"
    private let accessGroup: String?

    init(accessGroup: String? = nil) {
        self.accessGroup = accessGroup
    }

    deinit {
        self.removeAll()
    }

    private func query(userID: String? = nil) -> [String: Any] {
        var query: [String: Any] = [kSecClass as String: kSecClassGenericPassword, kSecAttrService as String: self.service]
        if let userID { query[kSecAttrAccount as String] = userID }
        if let accessGroup, !accessGroup.isEmpty { query[kSecAttrAccessGroup as String] = accessGroup }
        return query
    }

    func save(_ passcode: String, userID: String) throws {
        self.remove(userID: userID)
        var error: Unmanaged<CFError>?
        guard let access = SecAccessControlCreateWithFlags(nil, kSecAttrAccessibleWhenPasscodeSetThisDeviceOnly, .userPresence, &error) else {
            if let error { throw error.takeRetainedValue() as Error }
            throw StoreError(status: errSecParam)
        }
        var query = self.query(userID: userID)
        query[kSecAttrAccessControl as String] = access
        query[kSecValueData as String] = Data(passcode.utf8)
        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else { throw StoreError(status: status) }
    }

    func load(userID: String, context: LAContext) throws -> String {
        var query = self.query(userID: userID)
        context.localizedReason = "Sign in using the passcode saved on this device."
        query[kSecUseAuthenticationContext as String] = context
        query[kSecReturnData as String] = true
        query[kSecMatchLimit as String] = kSecMatchLimitOne
        var result: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        guard status == errSecSuccess else { throw StoreError(status: status) }
        guard let data = result as? Data, let passcode = String(data: data, encoding: .utf8) else {
            throw StoreError(status: errSecDecode)
        }
        return passcode
    }

    func remove(userID: String) {
        SecItemDelete(self.query(userID: userID) as CFDictionary)
    }

    func removeAll() {
        SecItemDelete(self.query() as CFDictionary)
    }
}
