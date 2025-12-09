import 'package:flutter_test/flutter_test.dart';
import 'package:sipod_b_p/sipod_b_p.dart';
import 'package:sipod_b_p/sipod_b_p_platform_interface.dart';
import 'package:sipod_b_p/sipod_b_p_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSipodBPPlatform
    with MockPlatformInterfaceMixin
    implements SipodBPPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<String?> openNativeView({String? argument}) {
    // TODO: implement openNativeView
    throw UnimplementedError();
  }
}

void main() {
  final SipodBPPlatform initialPlatform = SipodBPPlatform.instance;

  test('$MethodChannelSipodBP is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSipodBP>());
  });

  test('getPlatformVersion', () async {
    SipodBP SipodBPPlugin = SipodBP();
    MockSipodBPPlatform fakePlatform = MockSipodBPPlatform();
    SipodBPPlatform.instance = fakePlatform;

    expect(await SipodBPPlugin.getPlatformVersion(), '42');
  });
}
