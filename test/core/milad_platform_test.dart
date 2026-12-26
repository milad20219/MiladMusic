import 'dart:io';

import 'package:milad_app/core/platform/milad_platform.dart';
import 'package:flutter_test/flutter_test.dart';

/// Platform capability checks: the Linux desktop fallback branches depend on
/// these getters.
void main() {
  test('测试环境下 isTest 为真，且不会启用 Linux 桌面专属分支', () {
    expect(MiladPlatform.isTest, isTrue);
    expect(MiladPlatform.isLinuxDesktop, isFalse);
    expect(MiladPlatform.usesProtocolPlayback, isFalse);
  });

  test('内嵌 WebView 能力与当前宿主平台一致（测试宿主不含 WebView）', () {
    final expected =
        Platform.isWindows ||
        Platform.isAndroid ||
        Platform.isIOS ||
        Platform.isMacOS;
    expect(MiladPlatform.supportsInAppWebView, expected);
  });
}
