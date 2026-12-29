import Combine
@testable import FioriSwiftUICore
import WebKit
import XCTest

@MainActor
final class FioriWebViewContextTests: XCTestCase {
    func testConfigurationIsAppliedWhenWebViewIsCreated() {
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = .nonPersistent()
        let context = FioriWebViewContext(configuration: configuration)

        XCTAssertFalse(context.wkWebView.configuration.websiteDataStore.isPersistent)
        XCTAssertTrue(context.wkWebView.navigationDelegate === context)
    }

    func testAdoptingWebViewPreservesItsDelegateAndIdentity() {
        let webView = WKWebView()
        let delegate = NavigationDelegate()
        webView.navigationDelegate = delegate
        let context = FioriWebViewContext(wkWebView: webView)

        XCTAssertTrue(context.wkWebView === webView)
        XCTAssertTrue(context.wkWebView.navigationDelegate === delegate)
    }

    func testLoadingIsObservedAfterPresenterReplacesNavigationDelegate() async {
        let context = FioriWebViewContext()
        let webView = context.wkWebView
        let finished = self.expectation(description: "Navigation finished")
        let stopped = self.expectation(description: "Loading stopped after starting")
        let delegate = NavigationDelegate()
        delegate.didFinish = { finished.fulfill() }
        webView.navigationDelegate = delegate
        var sawLoading = false
        var sawStopped = false
        let observation = context.$isLoading.sink { isLoading in
            if isLoading {
                sawLoading = true
            } else if sawLoading, !sawStopped {
                sawStopped = true
                stopped.fulfill()
            }
        }
        defer { observation.cancel() }

        context.loadHTMLString("<html><head><title>SDK content</title></head><body>Loaded</body></html>")
        await self.fulfillment(of: [finished, stopped], timeout: 15)

        XCTAssertTrue(context.wkWebView === webView)
        XCTAssertTrue(webView.navigationDelegate === delegate)
        XCTAssertEqual(webView.title, "SDK content")
        XCTAssertFalse(context.isLoading)
    }

    func testMissingFileReportsNavigationError() async {
        let context = FioriWebViewContext()
        let failed = self.expectation(description: "Navigation failed")
        var reported = false
        let observation = context.$navigationError.sink { error in
            if error != nil, !reported {
                reported = true
                failed.fulfill()
            }
        }
        defer { observation.cancel() }

        let missingFile = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent(UUID().uuidString).appendingPathExtension("html")
        context.load(URLRequest(url: missingFile))
        await self.fulfillment(of: [failed], timeout: 15)
        XCTAssertNotNil(context.navigationError)
    }
}

@MainActor
private final class NavigationDelegate: NSObject, WKNavigationDelegate {
    var didFinish: (() -> Void)?

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        self.didFinish?()
    }
}
