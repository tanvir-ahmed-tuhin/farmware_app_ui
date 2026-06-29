import 'package:farmware_app_ui/utilites/app_color.dart';
import 'package:flutter/material.dart';


class CustomTittleSubtitle extends StatelessWidget {
  final String title;
  final String subtitle;
  const CustomTittleSubtitle({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        Text(
          textAlign: TextAlign.center,
          title,
          style: TextStyle(
            color: Appcolor.Primarycolor,
            fontWeight: FontWeight.bold,
            fontSize: 35,
          ),
        ),
        SizedBox(height: 10),
        Text(
          textAlign: TextAlign.center,
          subtitle,
          style: TextStyle(color: Appcolor.Primarycolor.withOpacity(.6)),
        ),
      ],
    );
  }
}
