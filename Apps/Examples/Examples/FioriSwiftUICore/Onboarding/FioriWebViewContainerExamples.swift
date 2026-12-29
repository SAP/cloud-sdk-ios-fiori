import FioriSwiftUICore
import FioriThemeManager
import SwiftUI

struct FioriWebViewContainerExamples: View {
    var body: some View {
        List {
            NavigationLink("Apple") {
                FioriWebViewContainerExample(title: "Apple", content: .url(URL(string: "https://www.apple.com")!))
            }
            NavigationLink("Google") {
                FioriWebViewContainerExample(title: "Google", content: .url(URL(string: "https://www.google.com")!))
            }
            NavigationLink("Custom Background") {
                FioriWebViewContainerExample(title: "Background Color", content: .html(Self.html), customizesBackground: true)
            }
            NavigationLink("Modal Dismissal") {
                FioriWebViewContainerModalExample()
            }
            NavigationLink("Loading and Custom Cancel Action") {
                FioriWebViewContainerExample(title: "Loading and Cancel", content: .html(Self.html), customizesCancel: true, showsLoadingControl: true)
            }
        }
        .navigationTitle("FioriWebViewContainer")
    }

    // Transparent HTML makes the web view's background visible without requiring a network connection.
    private static let html = """
    <!doctype html>
    <html>
    <head>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <style>
            :root { color-scheme: light dark; }
            html, body { background: transparent; }
            body { font: -apple-system-body; padding: 24px; }
        </style>
    </head>
    <body>
        <h1>Web Content</h1>
        <p>This page has a transparent background so you can see the container's background color.</p>
        <p><a href="https://www.apple.com">Open Apple</a></p>
    </body>
    </html>
    """
}

enum WebViewContainerExampleContent {
    case url(URL)
    case html(String)
}

struct FioriWebViewContainerExample: View {
    @Environment(\.dismiss) private var dismiss
    @State private var errorMessage: String?
    @State private var isBlueBackground = false
    @State private var keepsIndicatorVisible = false

    private let content: WebViewContainerExampleContent
    private let title: String
    private let customizesBackground: Bool
    private let customizesCancel: Bool
    private let showsLoadingControl: Bool

    init(title: String, content: WebViewContainerExampleContent, customizesBackground: Bool = false, customizesCancel: Bool = false, showsLoadingControl: Bool = false) {
        self.title = title
        self.customizesBackground = customizesBackground
        self.customizesCancel = customizesCancel
        self.showsLoadingControl = showsLoadingControl
        self.content = content
    }

    private var backgroundColor: Color {
        self.isBlueBackground ? Color(uiColor: .systemBlue) : Color.preferredColor(.primaryBackground)
    }

    private var container: FioriWebViewContainer {
        switch self.content {
        case .url(let url):
            return FioriWebViewContainer(url: url, backgroundColor: self.backgroundColor, isProcessing: self.keepsIndicatorVisible, didCancel: {
                self.dismiss()
            }, onNavigationError: {
                self.errorMessage = $0.localizedDescription
            })
        case .html(let html):
            if self.customizesCancel {
                return FioriWebViewContainer(htmlString: html, backgroundColor: self.backgroundColor, isProcessing: self.keepsIndicatorVisible, cancelAction: FioriButton { _ in Text("Close") }, didCancel: {
                    self.dismiss()
                }, onNavigationError: {
                    self.errorMessage = $0.localizedDescription
                })
            }
            return FioriWebViewContainer(htmlString: html, backgroundColor: self.backgroundColor, didCancel: {
                self.dismiss()
            }, onNavigationError: {
                self.errorMessage = $0.localizedDescription
            })
        }
    }

    var body: some View {
        self.container
            .navigationTitle(self.title)
            .toolbar {
                if self.customizesBackground {
                    ToolbarItem(placement: .topBarTrailing) {
                        FioriButton(action: { _ in self.isBlueBackground.toggle() }) { _ in
                            Text(self.isBlueBackground ? "Reset Default" : "Set Blue")
                        }
                        .fioriButtonStyle(FioriNavigationButtonStyle())
                    }
                }
                if self.showsLoadingControl {
                    ToolbarItem(placement: .bottomBar) {
                        Toggle("Show Processing Indicator", isOn: self.$keepsIndicatorVisible)
                            .font(.fiori(forTextStyle: .body))
                            .tint(Color.preferredColor(.tintColor))
                    }
                }
            }
            .alert("Unable to Load Page", isPresented: Binding(get: {
                self.errorMessage != nil
            }, set: { isPresented in
                if !isPresented { self.errorMessage = nil }
            })) {
                Button("OK", role: .cancel) { self.errorMessage = nil }
            } message: {
                Text(self.errorMessage ?? "")
            }
    }
}

struct FioriWebViewContainerModalExample: View {
    @State private var blocksInteractiveDismissal = true
    @State private var isPresented = false

    var body: some View {
        VStack(spacing: 24) {
            Toggle("Prevent Interactive Dismissal", isOn: self.$blocksInteractiveDismissal)
                .font(.fiori(forTextStyle: .body))
            FioriButton(action: { _ in self.isPresented = true }) { _ in
                Text("Present Web View Modal")
            }
            .fioriButtonStyle(FioriPrimaryButtonStyle())
            Text(self.blocksInteractiveDismissal
                ? "Use Cancel to close the web view. Swipe-down and outside-tap dismissal are blocked."
                : "Use Cancel, swipe down, or tap outside where supported to close the web view.")
                .font(.fiori(forTextStyle: .footnote))
                .foregroundStyle(Color.preferredColor(.secondaryLabel))
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.preferredColor(.primaryBackground))
        .tint(Color.preferredColor(.tintColor))
        .navigationTitle("Modal Presenter")
        .sheet(isPresented: self.$isPresented) {
            NavigationStack {
                FioriWebViewContainerExample(
                    title: self.blocksInteractiveDismissal ? "Modal (Dismiss Blocked)" : "Modal (Dismiss Allowed)",
                    content: .url(URL(string: "https://www.apple.com")!)
                )
            }
            .interactiveDismissDisabled(self.blocksInteractiveDismissal)
        }
    }
}

#Preview {
    NavigationStack {
        FioriWebViewContainerExamples()
    }
}
