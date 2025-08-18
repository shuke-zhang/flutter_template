import 'dart:io'; // 用于访问底层平台信息，如 Platform.isAndroid
import 'package:device_info_plus/device_info_plus.dart'; // 用于获取详细设备信息
import 'package:flutter/foundation.dart'; // 提供 kIsWeb 常量

/// 设备信息工具类
/// 用于判断当前运行平台（Android、iOS、Web、桌面）
/// 并在 Android 平台获取 SDK 版本信息
///
/// 参考链接:
/// https://medium.com/gskinner-team/flutter-simplify-platform-screen-size-detection-4cb6fc4f7ed1
class Device {
  /// 是否是桌面端（Windows、Linux、macOS，非 Web）
  static bool get isDesktop => !isWeb && (isWindows || isLinux || isMacOS);

  /// 是否是移动端（Android 或 iOS，非 Web）
  static bool get isMobile => isAndroid || isIOS;

  /// 是否是 Web 平台（通过 kIsWeb 判断）
  static bool get isWeb => kIsWeb;

  /// 是否是 Windows 平台（非 Web 且 Platform.isWindows）
  static bool get isWindows => !isWeb && Platform.isWindows;

  /// 是否是 Linux 平台
  static bool get isLinux => !isWeb && Platform.isLinux;

  /// 是否是 macOS 平台
  static bool get isMacOS => !isWeb && Platform.isMacOS;

  /// 是否是 Android 平台
  static bool get isAndroid => !isWeb && Platform.isAndroid;

  /// 是否是 Fuchsia 平台（Google 实验性系统）
  static bool get isFuchsia => !isWeb && Platform.isFuchsia;

  /// 是否是 iOS 平台
  static bool get isIOS => !isWeb && Platform.isIOS;

  /// 私有变量：Android 设备信息（由 initDeviceInfo 初始化）
  static late AndroidDeviceInfo _androidInfo;

  /// 初始化设备信息
  /// 注意：当前只在 Android 平台有效
  /// 在使用 getAndroidSdkInt 前应调用一次该方法
  static Future<void> initDeviceInfo() async {
    if (isAndroid) {
      final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      _androidInfo = await deviceInfo.androidInfo;
      print('设备信息: $_androidInfo');
    }
  }

  /// 获取 Android 的 SDK 版本号（如：33、34）
  static int getAndroidSdkInt() {
    if (isAndroid) {
      return _androidInfo.version.sdkInt;
    } else {
      return -1;
    }
  }
}
