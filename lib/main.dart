import 'package:flutter/material.dart';
import 'package:flutter_template/utils/device_utils.dart'; // 根据你的项目路径调整这个导入

void main() async {
  // ✅ 确保 Flutter 初始化完成（允许使用 async）
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ 初始化设备信息
  await Device.initDeviceInfo();

  // ✅ 输出平台信息
  if (Device.isAndroid) {
    final sdk = Device.getAndroidSdkInt();
    print('👉 当前平台是 Android，SDK 版本为: $sdk');
  } else if (Device.isIOS) {
    print('👉 当前平台是 iOS');
  } else if (Device.isWeb) {
    print('👉 当前平台是 Web');
  } else if (Device.isDesktop) {
    print('👉 当前平台是 桌面（Windows/Linux/macOS）');
  } else {
    print('👉 未知平台');
  }

  // 启动你的应用
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text(
            'Hello, Flutter!',
            style: TextStyle(fontSize: 24, color: Color(0xFF333333)),
          ),
        ),
      ),
    );
  }
}
