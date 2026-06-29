import 'dart:async';
import 'package:farmware_app_ui/welcome/welcome_Screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_x/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds:3), () {
      Get.to(() => WelcomeScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset('assets/images/splash.png',fit: BoxFit.cover,);
  }
}
