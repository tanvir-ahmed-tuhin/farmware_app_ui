import 'package:farmware_app_ui/utilites/app_color.dart';
import 'package:flutter/material.dart';

class CustomFromFile extends StatelessWidget {
  final String title;
  final bool? isSecured;
  final bool? isrequerd;

  const CustomFromFile({super.key, required this.title, this.isSecured, this.isrequerd});

  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      validator: isrequerd == true
          ? (String? value) {
        if (value!.isEmpty) {
          return 'This filed is requerd';
        }
        return null;
      }
          : null,
      obscureText: isSecured?? false,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none
        ),

        filled: true,
        fillColor:Appcolor.backgrounfcolor,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Appcolor.backgrounfcolor, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.red, width: 1.5),
        ),
        hintText: title,
      ),
    );
  }
}
