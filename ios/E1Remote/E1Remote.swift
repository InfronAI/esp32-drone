import SwiftUI
import Network
import WebKit

@main
struct E1RemoteApp: App {
    var body: some Scene { WindowGroup { ConnectionView() } }
}

struct ConnectionView: View {
    static let defaultHost = "192.168.4.1"
    @AppStorage("controllerHost") private var address = Self.defaultHost
    @AppStorage("controllerIPv4") private var lastAddress = ""
    @State private var selected: String?
    @Environment(\.scenePhase) private var phase
    private var validated: String? {
        let value = address.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if IPv4Address(value) != nil { return value }
        let host = value.hasSuffix(".") ? String(value.dropLast()) : value
        let labels = host.split(separator: ".", omittingEmptySubsequences: false)
        guard host.utf8.count <= 253, labels.count >= 2,
              labels.allSatisfy({ $0.range(of: #"^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$"#,
                                          options: .regularExpression) != nil }),
              labels.last?.contains(where: { $0.isLetter }) == true else { return nil }
        return host
    }

    var body: some View {
        Group {
            if let selected {
                RemotePage(host: selected, leave: { self.selected = nil })
            } else {
                VStack(alignment: .leading, spacing: 18) {
                    Image(systemName: "dot.radiowaves.left.and.right").font(.largeTitle).foregroundStyle(.mint)
                    Text("E1 MINI").font(.largeTitle.bold())
                    Text("将 iPhone 与飞控连接到同一 Wi-Fi。").foregroundStyle(.secondary)
                    Text("飞控域名或 IP").font(.headline)
                    TextField(Self.defaultHost, text: $address)
                        .textFieldStyle(.roundedBorder).keyboardType(.URL)
                        .textInputAutocapitalization(.never).autocorrectionDisabled()
                        .accessibilityLabel("飞控域名或 IP")
                    if address == Self.defaultHost, lastAddress != address, IPv4Address(lastAddress) != nil {
                        Button("手动使用上次的 IP（\(lastAddress)）") { address = lastAddress }
                            .font(.subheadline)
                    }
                    Button("进入遥控台") {
                        if let host = validated, IPv4Address(host) != nil { lastAddress = host }
                        selected = validated
                    }.buttonStyle(.borderedProminent).tint(.mint).foregroundStyle(.black)
                        .controlSize(.large).disabled(validated == nil)
                }.padding(28).frame(maxWidth: 450)
            }
        }.preferredColorScheme(.dark)
        .onAppear {
            let defaults = UserDefaults.standard
            if defaults.object(forKey: "controllerHost") == nil,
               let previous = defaults.string(forKey: "controllerIPv4"),
               IPv4Address(previous) != nil {
                address = previous
            }
        }
        .onChange(of: phase) { _, next in
            if next == .background { selected = nil }
        }
    }
}

struct RemotePage: UIViewRepresentable {
    let host: String
    let leave: () -> Void

    final class Navigation: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
        let leave: () -> Void
        init(leave: @escaping () -> Void) { self.leave = leave }
        func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
            if message.frameInfo.isMainFrame && message.name == "leaveRemote" { leave() }
        }
        func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            decisionHandler(action.navigationType == .linkActivated ? .cancel : .allow)
        }
    }

    func makeCoordinator() -> Navigation { Navigation(leave: leave) }
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .nonPersistent()
        config.userContentController.add(context.coordinator, name: "leaveRemote")
        let view = WKWebView(frame: .zero, configuration: config)
        view.navigationDelegate = context.coordinator
        view.isOpaque = false
        view.scrollView.bounces = false
        if let url = Bundle.main.url(forResource: "index", withExtension: "html"),
           let html = try? String(contentsOf: url, encoding: .utf8) {
            view.loadHTMLString(html, baseURL: URL(string: "http://\(host)/"))
        }
        return view
    }
    func updateUIView(_ view: WKWebView, context: Context) {}
    static func dismantleUIView(_ view: WKWebView, coordinator: Navigation) {
        view.configuration.userContentController.removeScriptMessageHandler(forName: "leaveRemote")
        view.stopLoading()
        view.loadHTMLString("", baseURL: nil)
    }
}
