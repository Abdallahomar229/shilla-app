import UIKit

/// Thin iPhone shell: a WKWebView shows the game from the app bundle (works offline),
/// with a JavaScript bridge for the narrator, haptics and Plus.
@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        true
    }
}

/// Apps built with the iOS 27 SDK must use the scene life cycle, or UIKit stops them at launch (TN3187).
final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        let w = UIWindow(windowScene: windowScene)
        w.backgroundColor = ShillaTheme.night
        w.rootViewController = WebViewController()
        w.makeKeyAndVisible()
        window = w
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // The phone is passed around, so the screen must not sleep mid-game
        UIApplication.shared.isIdleTimerDisabled = true
    }

    func sceneWillResignActive(_ scene: UIScene) {
        UIApplication.shared.isIdleTimerDisabled = false
    }
}

enum ShillaTheme {
    static let night = UIColor(red: 26.0 / 255.0, green: 16.0 / 255.0, blue: 51.0 / 255.0, alpha: 1)
}
