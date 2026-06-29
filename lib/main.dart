
import 'package:farmware_app_ui/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(myapp());
}

class myapp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   return GetMaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
