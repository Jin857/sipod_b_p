
import Flutter
import UIKit

// 声明遵循 FlutterPlugin 协议，以便能够被注册为 MethodCallDelegate
public class SipodBPMethodCallHandler: NSObject, FlutterPlugin { 
  
  // 静态变量用于保存 Flutter Result 对象，以便从原生界面回调
  private static var flutterResult: FlutterResult?

  // FlutterPlugin 协议要求实现该静态方法，即使我们不会在此处使用它
  public static func register(with registrar: FlutterPluginRegistrar) { 
    // 此处留空，注册和委托逻辑在 SipodBPPlugin 中
  }

  // MARK: - MethodChannel Handling

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS new " + UIDevice.current.systemVersion)
      
    case "openNativeView":
      // 1. 保存 result，以便后续从新界面返回结果
      // ⚠️ 修正：Result 对象只能被调用一次
      SipodBPMethodCallHandler.flutterResult = result
      
      // 2. 获取参数
      let arguments = call.arguments as? [String: Any]
      let argument = arguments?["argument"] as? String

      // 3. 启动 CustomNativeViewController
      if let viewController = UIApplication.shared.keyWindow?.rootViewController {
        let nativeVC = CustomNativeViewController()
        nativeVC.argumentFromFlutter = argument
        // 使用模态方式弹出
        viewController.present(nativeVC, animated: true, completion: nil)
      } else {
          result(FlutterError(code: "UNAVAILABLE", message: "Cannot access root view controller.", details: nil))
      }
        
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  // MARK: - Native Callbacks
   // 提供一个静态方法，供原生界面回调时调用
  public static func sendResultBackToFlutter(_ result: String) {
        // 关键：检查并调用 Result
        flutterResult?(result)
        flutterResult = nil // 使用后清空，防止重复调用导致 "Reply already submitted" 错误
  }
}