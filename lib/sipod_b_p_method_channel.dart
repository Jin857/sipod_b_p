import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'sipod_b_p_platform_interface.dart';

/// An implementation of [SipodBPPlatform] that uses method channels.
class MethodChannelSipodBP extends SipodBPPlatform {
  /// The method channel used to interact with the native platform.
  /// 1. 创建 MethodChannel (用于主动调用原生方法)
  @visibleForTesting
  final methodChannel = const MethodChannel('sipod_b_p');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  @override
  Future<String?> openNativeView({String? argument}) async {
    try {
      final String? result = await methodChannel.invokeMethod<String>(
        'openNativeView', // 与原生端约定的方法名
        {'argument': argument}, // 可传递参数到原生端
      );
      return result; // 接收原生界面返回的结果
    } on PlatformException catch (e) {
      return "Failed to open native view: '${e.message}'.";
    }
  }
}
