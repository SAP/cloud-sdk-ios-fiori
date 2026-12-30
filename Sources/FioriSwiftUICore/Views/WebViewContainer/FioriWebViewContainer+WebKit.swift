import FioriThemeManager
import Foundation
import SwiftUI
import WebKit

public extension FioriWebViewContainer {
    /// Displays a URL using an SDK-managed web view and automatic loading feedback.
    ///
    /// ```swift
    /// NavigationStack {
    ///     FioriWebViewContainer(url: url, didCancel: { dismiss() })
    ///         .navigationTitle("Web Content")
    /// }
    /// ```
    init(url: URL,
         configuration: WKWebViewConfiguration? = nil,
         backgroundColor: Color = .preferredColor(.primaryBackground),
         isProcessing: Bool = false,
         automaticallyShowsProcessingIndicator: Bool = true,
         cancelAction: FioriButton? = FioriButton { _ in Text("Cancel".localizedFioriString()) },
         didCancel: (() -> Void)? = nil,
         onNavigationError: ((Error) -> Void)? = nil)
    {
        self.init(request: URLRequest(url: url), configuration: configuration, backgroundColor: backgroundColor, isProcessing: isProcessing, automaticallyShowsProcessingIndicator: automaticallyShowsProcessingIndicator, cancelAction: cancelAction, didCancel: didCancel, onNavigationError: onNavigationError)
    }

    /// Displays a request, including its headers and HTTP method, in a web view managed by the SDK.
    ///
    /// The SDK preserves the web view across updates and loads again when the request changes.
    ///
    /// - Parameters:
    ///   - request: The request to load.
    ///   - configuration: The WebKit configuration applied when the web view is created.
    ///   - backgroundColor: The web view and scroll view background color.
    ///   - isProcessing: Shows processing feedback for additional caller-managed work. Defaults to `false`.
    ///   - automaticallyShowsProcessingIndicator: Follows WebKit loading state when `true`, the default.
    ///   - cancelAction: The Cancel button. Pass `nil` to hide it.
    ///   - didCancel: The Cancel callback. The caller manages dismissal.
    ///   - onNavigationError: The callback invoked when the SDK's navigation delegate reports a failure.
    init(request: URLRequest,
         configuration: WKWebViewConfiguration? = nil,
         backgroundColor: Color = .preferredColor(.primaryBackground),
         isProcessing: Bool = false,
         automaticallyShowsProcessingIndicator: Bool = true,
         cancelAction: FioriButton? = FioriButton { _ in Text("Cancel".localizedFioriString()) },
         didCancel: (() -> Void)? = nil,
         onNavigationError: ((Error) -> Void)? = nil)
    {
        self.init(source: .request(request), configuration: configuration, backgroundColor: backgroundColor, isProcessing: isProcessing, automaticallyShowsProcessingIndicator: automaticallyShowsProcessingIndicator, cancelAction: cancelAction, didCancel: didCancel, onNavigationError: onNavigationError)
    }

    /// Displays HTML in a web view managed by the SDK.
    ///
    /// The SDK preserves the web view across updates and loads again when the HTML or base URL changes.
    ///
    /// - Parameters:
    ///   - htmlString: The HTML document to load.
    ///   - baseURL: The base URL used to resolve relative URLs in the document. Defaults to `nil`.
    ///   - configuration: The WebKit configuration applied when the web view is created.
    ///   - backgroundColor: The web view and scroll view background color.
    ///   - isProcessing: Shows processing feedback for additional caller-managed work. Defaults to `false`.
    ///   - automaticallyShowsProcessingIndicator: Follows WebKit loading state when `true`, the default.
    ///   - cancelAction: The Cancel button. Pass `nil` to hide it.
    ///   - didCancel: The Cancel callback. The caller manages dismissal.
    ///   - onNavigationError: The callback invoked when the SDK's navigation delegate reports a failure.
    init(htmlString: String,
         baseURL: URL? = nil,
         configuration: WKWebViewConfiguration? = nil,
         backgroundColor: Color = .preferredColor(.primaryBackground),
         isProcessing: Bool = false,
         automaticallyShowsProcessingIndicator: Bool = true,
         cancelAction: FioriButton? = FioriButton { _ in Text("Cancel".localizedFioriString()) },
         didCancel: (() -> Void)? = nil,
         onNavigationError: ((Error) -> Void)? = nil)
    {
        self.init(source: .html(htmlString, baseURL: baseURL), configuration: configuration, backgroundColor: backgroundColor, isProcessing: isProcessing, automaticallyShowsProcessingIndicator: automaticallyShowsProcessingIndicator, cancelAction: cancelAction, didCancel: didCancel, onNavigationError: onNavigationError)
    }

    /// Displays the web view owned by a caller-supplied context. The caller loads content through the context.
    init(webViewContext: FioriWebViewContext,
         backgroundColor: Color = .preferredColor(.primaryBackground),
         isProcessing: Bool = false,
         automaticallyShowsProcessingIndicator: Bool = true,
         cancelAction: FioriButton? = FioriButton { _ in Text("Cancel".localizedFioriString()) },
         didCancel: (() -> Void)? = nil,
         onNavigationError: ((Error) -> Void)? = nil)
    {
        self.init(cancelAction: { cancelAction }, webContent: {
            FioriManagedWebContent(context: webViewContext, backgroundColor: backgroundColor, automaticallyShowsProcessingIndicator: automaticallyShowsProcessingIndicator, onNavigationError: onNavigationError)
        }, isProcessing: isProcessing, didCancel: didCancel)
    }
}

private extension FioriWebViewContainer {
    init(source: FioriWebContentSource, configuration: WKWebViewConfiguration?, backgroundColor: Color, isProcessing: Bool, automaticallyShowsProcessingIndicator: Bool, cancelAction: FioriButton?, didCancel: (() -> Void)?, onNavigationError: ((Error) -> Void)?) {
        self.init(cancelAction: { cancelAction }, webContent: {
            FioriOwnedWebContent(source: source, configuration: configuration, backgroundColor: backgroundColor, automaticallyShowsProcessingIndicator: automaticallyShowsProcessingIndicator, onNavigationError: onNavigationError)
        }, isProcessing: isProcessing, didCancel: didCancel)
    }
}

private enum FioriWebContentSource: Equatable {
    case request(URLRequest)
    case html(String, baseURL: URL?)
}

private struct FioriOwnedWebContent: View {
    @StateObject private var context: FioriWebViewContext
    @State private var lastLoadedSource: FioriWebContentSource?
    let source: FioriWebContentSource
    let backgroundColor: Color
    let automaticallyShowsProcessingIndicator: Bool
    let onNavigationError: ((Error) -> Void)?

    init(source: FioriWebContentSource, configuration: WKWebViewConfiguration?, backgroundColor: Color, automaticallyShowsProcessingIndicator: Bool, onNavigationError: ((Error) -> Void)?) {
        self._context = StateObject(wrappedValue: FioriWebViewContext(configuration: configuration))
        self.source = source
        self.backgroundColor = backgroundColor
        self.automaticallyShowsProcessingIndicator = automaticallyShowsProcessingIndicator
        self.onNavigationError = onNavigationError
    }

    var body: some View {
        FioriManagedWebContent(context: self.context, backgroundColor: self.backgroundColor, automaticallyShowsProcessingIndicator: self.automaticallyShowsProcessingIndicator, onNavigationError: self.onNavigationError)
            .task(id: self.source) {
                guard !Task.isCancelled, self.lastLoadedSource != self.source else { return }
                self.lastLoadedSource = self.source
                switch self.source {
                case .request(let request):
                    self.context.load(request)
                case .html(let html, let baseURL):
                    self.context.loadHTMLString(html, baseURL: baseURL)
                }
            }
    }
}

private struct FioriManagedWebContent: View {
    @ObservedObject var context: FioriWebViewContext
    let backgroundColor: Color
    let automaticallyShowsProcessingIndicator: Bool
    let onNavigationError: ((Error) -> Void)?

    var body: some View {
        FioriWebViewRepresentable(wkWebView: self.context.wkWebView, backgroundColor: self.backgroundColor)
            .id(ObjectIdentifier(self.context.wkWebView))
            .background(self.backgroundColor)
            .preference(key: FioriWebViewLoadingPreferenceKey.self, value: self.automaticallyShowsProcessingIndicator && self.context.isLoading)
            .onReceive(self.context.$navigationError) { error in
                if let error { self.onNavigationError?(error) }
            }
    }
}

struct FioriWebViewLoadingPreferenceKey: PreferenceKey {
    static let defaultValue = false

    static func reduce(value: inout Bool, nextValue: () -> Bool) {
        value = value || nextValue()
    }
}

struct FioriWebViewRepresentable: UIViewRepresentable {
    let wkWebView: WKWebView
    let backgroundColor: Color

    func makeUIView(context: Context) -> WKWebView {
        self.configureBackground(self.wkWebView)
        return self.wkWebView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        self.configureBackground(uiView)
    }

    private func configureBackground(_ webView: WKWebView) {
        let color = self.backgroundColor.uiColor()
        webView.backgroundColor = color
        webView.scrollView.backgroundColor = color
        // Allow transparent HTML to reveal the supplied background color.
        webView.isOpaque = false
    }
}
