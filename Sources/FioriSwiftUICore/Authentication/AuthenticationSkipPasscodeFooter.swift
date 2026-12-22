import FioriThemeManager
import SwiftUI

/// Shared bottom action area for the built-in Authentication layouts.
struct AuthenticationSkipPasscodeFooterModifier: ViewModifier {
    @Environment(\.authenticationNoPasscodeRequired) private var showsSkipPasscode
    @Environment(\.authenticationDidSkipPasscode) private var didSkipPasscode
    @Environment(\.displayScale) private var displayScale

    func body(content: Content) -> some View {
        content.safeAreaInset(edge: .bottom, spacing: 0) {
            if self.showsSkipPasscode {
                VStack(spacing: 0) {
                    Color.preferredColor(.separator)
                        .frame(height: 1 / self.displayScale)

                    FioriButton(action: { _ in self.didSkipPasscode?() }) { _ in
                        Text("Skip For Now".localizedFioriString())
                    }
                    .fioriButtonStyle(FioriSecondaryButtonStyle(colorStyle: .tint, maxWidth: .infinity, minHeight: 44))
                    .disabled(self.didSkipPasscode == nil)
                    .frame(maxWidth: 672)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 6)
                    .frame(maxWidth: .infinity)
                }
                .background(Color.preferredColor(.chrome))
            }
        }
    }
}
