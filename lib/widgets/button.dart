import 'package:flutter/material.dart';

class CustomButtonWidget extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;
  final Color backgroundColor; // Add the backgroundColor parameter
  final double verticalPadding;
  final double horizontalPadding;

  const CustomButtonWidget({
    super.key,
    required this.buttonText,
    required this.onPressed,
    this.backgroundColor = Colors.blue, // Default color is blue
    this.verticalPadding = 15.0,
    this.horizontalPadding = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor, // Use the backgroundColor parameter
          padding: EdgeInsets.symmetric(
            vertical: verticalPadding,
            horizontal: horizontalPadding,
          ),
        ),
        child: Text(buttonText),
      ),
    );
  }
}
