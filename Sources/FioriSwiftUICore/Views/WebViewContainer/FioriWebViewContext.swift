import Combine
import Foundation
import WebKit

/// Owns the web view and loading state displayed by a `FioriWebViewContainer`.
@MainActor
public final class FioriWebViewContext: NSObject, ObservableObject, WKNavigationDelegate {
    public let wkWebView: WKWebView

    @Published public private(set) var isLoading: Bool

    @Published public private(set) var navigationError: Error?

    private var loadingObservation: NSKeyValueObservation?

    /// Creates an SDK-managed web view using the supplied configuration.
    public convenience init(configuration: WKWebViewConfiguration? = nil) {
        self.init(wkWebView: WKWebView(frame: .zero, configuration: configuration ?? WKWebViewConfiguration()))
    }

    public init(wkWebView: WKWebView) {
        self.wkWebView = wkWebView
        self.isLoading = wkWebView.isLoading
        super.init()
        if wkWebView.navigationDelegate == nil {
            wkWebView.navigationDelegate = self
        }
        self.loadingObservation = wkWebView.observe(\.isLoading, options: [.initial, .new]) { [weak self] _, _ in
            // Publish outside SwiftUI's representable update pass and read the latest WebKit state.
            Task { @MainActor [weak self] in
                guard let self else { return }
                self.isLoading = self.wkWebView.isLoading
            }
        }
    }

    /// Loads a request into the context's existing web view.
    @discardableResult
    public func load(_ request: URLRequest) -> WKNavigation? {
        self.navigationError = nil
        return self.wkWebView.load(request)
    }

    /// Loads HTML into the context's existing web view.
    @discardableResult
    public func loadHTMLString(_ htmlString: String, baseURL: URL? = nil) -> WKNavigation? {
        self.navigationError = nil
        return self.wkWebView.loadHTMLString(htmlString, baseURL: baseURL)
    }

    public func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        self.handleNavigationError(error)
    }

    public func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        self.handleNavigationError(error)
    }

    private func handleNavigationError(_ error: Error) {
        let nsError = error as NSError
        if nsError.domain != NSURLErrorDomain || nsError.code != NSURLErrorCancelled {
            self.navigationError = error
        }
    }
}
