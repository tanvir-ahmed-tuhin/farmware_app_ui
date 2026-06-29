import 'package:farmware_app_ui/auth/login_screen.dart';
import 'package:farmware_app_ui/auth/register_Screen.dart';
import 'package:farmware_app_ui/utilites/app_color.dart';
import 'package:farmware_app_ui/widgets/Custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: Appcolor.Primarycolor),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to',
                  style: TextStyle(
                    color: Appcolor.Primarycolor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Farmware Mart',
                  style: TextStyle(
                    color: Appcolor.Primarycolor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Quality you can trust',
                  style: TextStyle(color: Appcolor.Primarycolor, fontSize: 14),
                ),
              ],
            ),
            Center(
              child: SizedBox(
                height: 300,
                width: 300,
                child: Image.asset('assets/images/buscat.png'),
              ),
            ),
            CustomButton(title: 'Login',ontap: () => Get.to(()=>LoginScreen()),),
            SizedBox(
              height: 20,
              child: Center(
                child: Text(
                  'or',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
              CustomButton(
              title: 'Create account',
              ontap: () => Get.to(()=> RegisterScreen()),
              textcolor: Colors.green,
              backgroundcolor: Appcolor.backgrounfcolor,
            ),
          ],
        ),
      ),
    );
  }
}
