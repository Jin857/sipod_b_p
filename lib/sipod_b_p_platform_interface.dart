import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'sipod_b_p_method_channel.dart';

abstract class SipodBPPlatform extends PlatformInterface {
  /// Constructs a SipodBPPlatform.
  SipodBPPlatform() : super(token: _token);

  static final Object _token = Object();

  static SipodBPPlatform _instance = MethodChannelSipodBP();

  /// The default instance of [SipodBPPlatform] to use.
  ///
  /// Defaults to [MethodChannelSipodBP].
  static SipodBPPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SipodBPPlatform] when
  /// they register themselves.
  static set instance(SipodBPPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<String?> openNativeView({String? argument}) {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
