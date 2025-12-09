import 'sipod_b_p_platform_interface.dart';

class SipodBP {
  Future<String?> getPlatformVersion() {
    return SipodBPPlatform.instance.getPlatformVersion();
  }

  Future<String?> openNativeView({String? argument}) {
    return SipodBPPlatform.instance.openNativeView();
  }
}
