import Cocoa
import WebKit

let home = URL(string: "https://gattgati-wq.github.io/gacchigachi-floor/floor/v5/")!

final class App: NSObject, NSApplicationDelegate, WKNavigationDelegate {
    var window: NSWindow!
    var web: WKWebView!

    func applicationDidFinishLaunching(_ n: Notification) {
        let size = NSRect(x: 0, y: 0, width: 447, height: 357)   // 親方M1で実寸10×8cm
        window = NSWindow(contentRect: size, styleMask: [.titled, .closable, .miniaturizable, .resizable],
                          backing: .buffered, defer: false)
        window.title = "フロア"
        let conf = WKWebViewConfiguration()
        web = WKWebView(frame: size, configuration: conf)
        web.navigationDelegate = self
        window.contentView = web
        window.center()
        window.makeKeyAndOrderFront(nil)
        reload(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

    @objc func reload(_ sender: Any?) {
        web.load(URLRequest(url: home, cachePolicy: .reloadIgnoringLocalCacheData))
    }

    // このページ以外へは移動させない
    func webView(_ w: WKWebView, decidePolicyFor a: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        let u = a.request.url
        decisionHandler(u?.host == home.host || u?.scheme == "about" ? .allow : .cancel)
    }

    func webView(_ w: WKWebView, didFinish nav: WKNavigation!) { print("loaded \(w.frame.size)"); fflush(stdout) }

    func webView(_ w: WKWebView, didFailProvisionalNavigation nav: WKNavigation!, withError e: Error) {
        print("load failed: \(e.localizedDescription)"); fflush(stdout)
        w.loadHTMLString("<meta charset=utf-8><p style='font:15px -apple-system;padding:12px'>読み込めんかった。30秒後にもう一回読む（⌘Rでも）</p>", baseURL: nil)
        DispatchQueue.main.asyncAfter(deadline: .now() + 30) { self.reload(nil) }
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ a: NSApplication) -> Bool { true }
}

let app = NSApplication.shared
let delegate = App()
app.delegate = delegate
app.setActivationPolicy(.regular)

let menu = NSMenu()
let item = NSMenuItem()
menu.addItem(item)
let sub = NSMenu()
sub.addItem(withTitle: "再読み込み", action: #selector(App.reload(_:)), keyEquivalent: "r")
sub.addItem(withTitle: "終了", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
item.submenu = sub
app.mainMenu = menu
app.run()
