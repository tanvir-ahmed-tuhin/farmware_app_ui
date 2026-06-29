import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final void Function()? ontap;
  final Color? backgroundcolor;
  final Color? textcolor;

  const CustomButton({
    super.key,
    required this.title,
    this.ontap,
    this.backgroundcolor,
    this.textcolor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(width: 1, color: Colors.green),
          color: backgroundcolor ?? Colors.green,
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: textcolor ?? Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
