import SwiftUI
import WebKit
import AVFoundation

// L'app affiche le jeu web (dossier Web/) dans une WKWebView, entièrement hors ligne.
// Les fichiers sont servis par un schéma maison « app:// » pour que fetch() des sons fonctionne
// et que les réglages et la voix enregistrée (localStorage / IndexedDB) soient conservés.

@main
struct MemoryQuiParleApp: App {
    init() {
        // Le son joue même si l'iPad est en mode silencieux (c'est un jeu sonore pour enfants).
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    var body: some Scene {
        WindowGroup {
            GameView()
                .background(Color("Fond").ignoresSafeArea())
                .persistentSystemOverlays(.hidden)
                .statusBarHidden()
        }
    }
}

struct GameView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.setURLSchemeHandler(BundleSchemeHandler(), forURLScheme: "app")
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.websiteDataStore = .default()

        let web = WKWebView(frame: .zero, configuration: config)
        web.isOpaque = false
        web.backgroundColor = .clear
        web.scrollView.backgroundColor = .clear
        web.scrollView.bounces = false
        web.scrollView.pinchGestureRecognizer?.isEnabled = false
        web.allowsLinkPreview = false
        web.uiDelegate = context.coordinator
        web.navigationDelegate = context.coordinator
        // « -start trouve-sons » au lancement ouvre directement un écran (utile pour les captures App Store).
        let start = UserDefaults.standard.string(forKey: "start").map { "#" + $0 } ?? ""
        web.load(URLRequest(url: URL(string: "app://jeu/index.html" + start)!))
        return web
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKUIDelegate, WKNavigationDelegate {
        // Micro pour « Ma voix » : iOS affiche sa propre demande d'autorisation (texte dans Info.plist).
        func webView(_ webView: WKWebView,
                     requestMediaCapturePermissionFor origin: WKSecurityOrigin,
                     initiatedByFrame frame: WKFrameInfo,
                     type: WKMediaCaptureType,
                     decisionHandler: @escaping (WKPermissionDecision) -> Void) {
            decisionHandler(type == .microphone ? .grant : .deny)
        }

        // Aucun lien sortant : l'app reste dans le jeu (exigence de la catégorie Enfants).
        func webView(_ webView: WKWebView,
                     decidePolicyFor action: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            decisionHandler(action.request.url?.scheme == "app" ? .allow : .cancel)
        }

        #if DEBUG
        // Vérification au lancement (debug seulement) : les sons se chargent-ils, le micro est-il disponible ?
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            let js = """
            const j = await (await fetch('audio/fr.json')).json();
            const w = await (await fetch('audio/fr.wav')).arrayBuffer();
            return JSON.stringify({clips: Object.keys(j).length, wavBytes: w.byteLength,
              secure: window.isSecureContext, micro: !!(navigator.mediaDevices && navigator.mediaDevices.getUserMedia),
              recorder: typeof MediaRecorder !== 'undefined', idb: typeof indexedDB !== 'undefined'});
            """
            webView.callAsyncJavaScript(js, arguments: [:], in: nil, in: .page) { result in
                print("MEMORY-CHECK", (try? result.get()) ?? "erreur: \(result)")
            }
        }
        #endif

        // Si le contenu web plante (mémoire), on recharge le jeu.
        func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
            webView.reload()
        }
    }
}

final class BundleSchemeHandler: NSObject, WKURLSchemeHandler {
    private let root = Bundle.main.url(forResource: "Web", withExtension: nil)!
    private let types = ["html": "text/html; charset=utf-8", "json": "application/json",
                         "wav": "audio/wav", "js": "text/javascript", "css": "text/css",
                         "png": "image/png", "svg": "image/svg+xml"]

    func webView(_ webView: WKWebView, start task: WKURLSchemeTask) {
        guard let url = task.request.url else { return }
        var path = url.path
        if path.isEmpty || path == "/" { path = "/index.html" }
        let file = root.appendingPathComponent(String(path.dropFirst())).standardizedFileURL
        guard file.path.hasPrefix(root.standardizedFileURL.path),
              let data = try? Data(contentsOf: file) else {
            task.didFailWithError(URLError(.fileDoesNotExist))
            return
        }
        let mime = types[file.pathExtension.lowercased()] ?? "application/octet-stream"
        let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: "HTTP/1.1",
                                       headerFields: ["Content-Type": mime, "Content-Length": "\(data.count)"])!
        task.didReceive(response)
        task.didReceive(data)
        task.didFinish()
    }

    func webView(_ webView: WKWebView, stop task: WKURLSchemeTask) {}
}
