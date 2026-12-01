import Flutter
import UIKit
import Foundation

/// Native iOS implementation of [CwStoreChecker].
public class CwStoreCheckerPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "com.coffeeweb/cw_store_checker",
      binaryMessenger: registrar.messenger()
    )
    let instance = CwStoreCheckerPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "getSource" else {
      result(FlutterMethodNotImplemented)
      return
    }

    if isRunningInTestFlightEnvironment() {
      result("TestFlight")
    } else if isRunningInAppStoreEnvironment() {
      result("AppStore")
    } else {
      result("")
    }
  }

  private func isRunningInTestFlightEnvironment() -> Bool {
    if isSimulator() {
      return false
    }
    return isAppStoreReceiptSandbox() && !hasEmbeddedMobileProvision()
  }

  private func isRunningInAppStoreEnvironment() -> Bool {
    if isSimulator() {
      return false
    }
    return !(isAppStoreReceiptSandbox() || hasEmbeddedMobileProvision())
  }

  private func hasEmbeddedMobileProvision() -> Bool {
    Bundle.main.path(forResource: "embedded", ofType: "mobileprovision") != nil
  }

  private func isAppStoreReceiptSandbox() -> Bool {
    if isSimulator() {
      return false
    }
    guard let appStoreReceiptURL = Bundle.main.appStoreReceiptURL else {
      return false
    }
    return appStoreReceiptURL.lastPathComponent == "sandboxReceipt"
  }

  private func isSimulator() -> Bool {
    #if targetEnvironment(simulator)
    return true
    #else
    return false
    #endif
  }
}
