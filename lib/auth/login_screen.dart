import 'package:farmware_app_ui/home_screen.dart';
import 'package:farmware_app_ui/widgets/Custom_button.dart';
import 'package:farmware_app_ui/widgets/Custom_from_file.dart';
import 'package:farmware_app_ui/widgets/custom_sub_title.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(25),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 100),
              Center(
                child: CustomTittleSubtitle(
                  title: ' Login Here',
                  subtitle:
                      'Login your account and start\n ordering the best quality products',
                ),
              ),
              SizedBox(height: 90),
              SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      CustomFromFile(title: 'Mail address', isrequerd: true),
                      SizedBox(height: 15),
                      CustomFromFile(
                        title: 'Password',
                        isrequerd: true,
                        isSecured: true,
                      ),
                      SizedBox(height: 15),
                      SizedBox(height: 70),
                      CustomButton(
                        title: 'Sign Up',
                        ontap: () {
                          if (formKey.currentState!.validate()) {
                            Get.to(() => HomeScreen());
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
