import SwiftUI
import WebKit

@main
struct SLIBusinessApp: App {
    var body: some Scene {
        WindowGroup {
            AdminWebView()
                .ignoresSafeArea(edges: .bottom)
                .preferredColorScheme(.dark)
        }
    }
}

struct AdminWebView: UIViewRepresentable {

    func makeUIView(context: Context) -> WKWebView {

        let config = WKWebViewConfiguration()

        config.websiteDataStore = .default()
        config.allowsInlineMediaPlayback = true

        let webView = WKWebView(
            frame: .zero,
            configuration: config
        )

        webView.allowsBackForwardNavigationGestures = true
        webView.navigationDelegate = context.coordinator

        let url = URL(
            string: "https://studiolineindia.com/Admin/login.php"
        )!

        webView.load(URLRequest(url: url))

        return webView
    }

    func updateUIView(
        _ uiView: WKWebView,
        context: Context
    ) {}

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    class Coordinator: NSObject, WKNavigationDelegate {

        func webView(
            _ webView: WKWebView,
            decidePolicyFor navigationAction: WKNavigationAction,
            decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
        ) {
            guard let url = navigationAction.request.url,
                  url.scheme == "https",
                  let host = url.host,
                  ["studiolineindia.com",
                   "www.studiolineindia.com"].contains(host)
            else {
                decisionHandler(.cancel)
                return
            }

            decisionHandler(.allow)
        }
    }
}
