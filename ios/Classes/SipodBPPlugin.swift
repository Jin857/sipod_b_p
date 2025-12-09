
import Flutter
import UIKit

public class SipodBPPlugin: NSObject, FlutterPlugin {
  
  // 实例变量用于持有桥接处理器
  private var methodCallHandler: SipodBPMethodCallHandler?

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "sipod_b_p", binaryMessenger: registrar.messenger())
    let instance = SipodBPPlugin()
    
    // 实例化桥接处理器
    instance.methodCallHandler = SipodBPMethodCallHandler()
    
    // 将 MethodChannel 的调用委托给 methodCallHandler
    registrar.addMethodCallDelegate(instance.methodCallHandler!, channel: channel)
  }
    
  // 注意：handle 方法已从该文件移除，由 SipodBPMethodCallHandler 负责处理
}