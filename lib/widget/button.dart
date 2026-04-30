import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String nameButton;
  final VoidCallback? onPressedButton;
  // voidCallback buat ngebalikin function kayak elevated button
  // ? kalo gak ada function tetep jalan
  final double heightButton;
  final double widthButton;

  const CustomButton({
    super.key,
    required this.nameButton,
    required this.onPressedButton,
    this.heightButton = 50,
    this.widthButton = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: heightButton,
      width: widthButton,
      child: ElevatedButton(
        onPressed: onPressedButton,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
        ),
        child: Text(
          nameButton,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
