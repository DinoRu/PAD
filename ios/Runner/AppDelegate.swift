import Flutter
import UIKit
import YandexMapsMobile

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Your preferred language. Not required, defaults to system language
    YMKMapKit.setApiKey("28467329-b665-4cf2-870c-63f3b6cb63f4")

    // Manually register the YandexMap view factory (fallback)
    // let registrar = self.registrar(forPlugin: "YandexMapkitPlugin")
    // registrar?.register(YMKMapViewFactory(), withId: "yandex_mapkit/yandex_map")

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
