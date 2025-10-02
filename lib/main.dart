//  import 'package:device_preview/device_preview.dart';
// import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:my_app/app_dashboard.dart';
import 'package:flutter/services.dart';
import 'package:my_app/app_colors.dart';
// ignore: unused_import
import 'package:my_app/login_user.dart';
// import 'package:my_app/menu/home_dashboard.dart';
// ignore: unused_import
import 'package:my_app/singup_user.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:my_app/splash_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyHomeApp());
  // runApp(
  //   DevicePreview(
  //     builder: (context) => const MyHomeApp(),
  //     enabled: true,
  //     tools: [...DevicePreview.defaultTools],
  //   ),
  // );
}

void config() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.dark
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.yellow
    ..backgroundColor = Colors.green
    ..indicatorColor = Colors.yellow
    ..textColor = Colors.yellow
    // ignore: deprecated_member_use
    ..maskColor = Colors.blue.withOpacity(0.5)
    ..userInteractions = true
    ..dismissOnTap = false;
  //  ..customAnimation = CustomAnimation();
}

class MyHomeApp extends StatelessWidget {
  const MyHomeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'C103d3 App',
      //  home: const LoginUser(),
      home: const SplashScreen(),
      // theme: ,
      theme: ThemeData.light().copyWith(
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.bgColor,
          titleTextStyle: TextStyle(color: AppColors.white, fontSize: 20),
          systemOverlayStyle: SystemUiOverlayStyle.light,
          iconTheme: IconThemeData(color: AppColors.white),
        ),
      ),
      builder: EasyLoading.init(),
    );
  }
}
