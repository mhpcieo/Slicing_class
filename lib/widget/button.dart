import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String nameButton;
  final VoidCallback? onPressedButton;
  final double heightButton;
  final double widthButton;
  final Color fontColor;
  final Color backColor;

  const CustomButton({
    super.key,
    required this.nameButton,
    required this.onPressedButton,
    this.heightButton = 50,
    this.widthButton = double.infinity,
    required this.fontColor,
    required this.backColor,
    required String textButton,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: heightButton,
      width: widthButton,
      child: ElevatedButton(
        onPressed: onPressedButton,
        style: ElevatedButton.styleFrom(
          backgroundColor: backColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          nameButton,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: fontColor,
          ),
        ),
      ),
    );
  }
}
