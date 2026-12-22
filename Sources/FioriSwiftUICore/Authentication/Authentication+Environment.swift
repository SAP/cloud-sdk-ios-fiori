import Foundation
import SwiftUI

private struct AuthenticationRetryLimitKey: EnvironmentKey {
    static let defaultValue = -1
}

private struct AuthenticationAttemptsRemainingKey: EnvironmentKey {
    static let defaultValue: Int? = nil
}

private struct AuthenticationErrorMessageKey: EnvironmentKey {
    static let defaultValue: String? = nil
}

private struct AuthenticationNoPasscodeRequiredKey: EnvironmentKey {
    static let defaultValue = false
}

private struct AuthenticationDidSkipPasscodeKey: EnvironmentKey {
    static let defaultValue: (() -> Void)? = nil
}

private struct AuthenticationLocalizingDigitsKey: EnvironmentKey {
    static let defaultValue = false
}

public extension EnvironmentValues {
    /// Initial allowed attempts displayed by Authentication. A negative value means unlimited.
    /// The application enforces the limit and supplies updated authenticationAttemptsRemaining.
    var authenticationRetryLimit: Int {
        get { self[AuthenticationRetryLimitKey.self] }
        set { self[AuthenticationRetryLimitKey.self] = newValue }
    }

    /// Attempts remaining as reported by the application. Zero disables the primary sign-in action.
    var authenticationAttemptsRemaining: Int? {
        get { self[AuthenticationAttemptsRemainingKey.self] }
        set { self[AuthenticationAttemptsRemainingKey.self] = newValue }
    }

    /// Authentication error text displayed below the input area.
    var authenticationErrorMessage: String? {
        get { self[AuthenticationErrorMessageKey.self] }
        set { self[AuthenticationErrorMessageKey.self] = newValue }
    }

    /// Whether the Authentication layout displays a Skip Passcode button.
    var authenticationNoPasscodeRequired: Bool {
        get { self[AuthenticationNoPasscodeRequiredKey.self] }
        set { self[AuthenticationNoPasscodeRequiredKey.self] = newValue }
    }

    /// The application's handler for the Skip Passcode button.
    var authenticationDidSkipPasscode: (() -> Void)? {
        get { self[AuthenticationDidSkipPasscodeKey.self] }
        set { self[AuthenticationDidSkipPasscodeKey.self] = newValue }
    }

    /// Converts decimal digits in authentication passcode input to Latin 0-9 digits.
    /// Built-in secure inputs and PasscodePolicyAuthenticationStyle observe this value.
    var authenticationIsLocalizingDigitsToLatin: Bool {
        get { self[AuthenticationLocalizingDigitsKey.self] }
        set { self[AuthenticationLocalizingDigitsKey.self] = newValue }
    }
}

public extension View {
    /// Sets the initial attempt limit displayed by Authentication descendants.
    /// A negative value means unlimited. The application enforces the limit.
    func authenticationRetryLimit(_ limit: Int) -> some View {
        self.environment(\.authenticationRetryLimit, limit)
    }

    /// Reports remaining attempts. Zero disables the primary sign-in action.
    /// Pass nil to use the initial authenticationRetryLimit.
    func authenticationAttemptsRemaining(_ remaining: Int?) -> some View {
        self.environment(\.authenticationAttemptsRemaining, remaining)
    }

    /// Sets the authentication error text. Pass nil to clear the environment error.
    func authenticationErrorMessage(_ message: String?) -> some View {
        self.environment(\.authenticationErrorMessage, message)
    }

    /// Configures the Skip Passcode button and the application's skip handler together.
    /// When false, the button is hidden and the handler is cleared.
    func authenticationNoPasscodeRequired(_ noPasscodeRequired: Bool = true, onSkip: @escaping () -> Void) -> some View {
        self.environment(\.authenticationNoPasscodeRequired, noPasscodeRequired)
            .environment(\.authenticationDidSkipPasscode, noPasscodeRequired ? onSkip : nil)
    }

    /// Controls conversion of decimal digits to Latin 0-9 in supported authentication inputs.
    func authenticationIsLocalizingDigitsToLatin(_ localizesDigits: Bool = true) -> some View {
        self.environment(\.authenticationIsLocalizingDigitsToLatin, localizesDigits)
    }
}

extension EnvironmentValues {
    var authenticationEffectiveAttemptsRemaining: Int? {
        self.authenticationAttemptsRemaining ?? (self.authenticationRetryLimit >= 0 ? self.authenticationRetryLimit : nil)
    }

    var authenticationRetriesExhausted: Bool {
        self.authenticationEffectiveAttemptsRemaining == 0
    }

    func authenticationMessage(errorMessage: String? = nil) -> String? {
        var messages = [String]()
        let error = errorMessage?.isEmpty == false ? errorMessage : self.authenticationErrorMessage
        if let message = error, !message.isEmpty {
            messages.append(message)
        }
        if let remaining = self.authenticationEffectiveAttemptsRemaining, remaining >= 0 {
            if remaining == 0 {
                messages.append("No more attempts left.".localizedFioriString())
            } else if remaining == 1 {
                messages.append("You have 1 attempt left".localizedFioriString())
            } else {
                messages.append(String(format: "You have %d attempts left".localizedFioriString(), remaining))
            }
        }
        return messages.isEmpty ? nil : messages.joined(separator: "\n")
    }
}

func authenticationLatinDigits(_ value: String) -> String {
    value.map { character in
        guard character.unicodeScalars.count == 1,
              let scalar = character.unicodeScalars.first,
              CharacterSet.decimalDigits.contains(scalar),
              let digit = character.wholeNumberValue,
              (0 ... 9).contains(digit)
        else { return String(character) }
        return String(digit)
    }.joined()
}
