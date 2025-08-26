import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_pages.dart';

class ForgotPasswordWidget extends StatelessWidget {
  const ForgotPasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        Get.toNamed(
          AppRoutes.forgotPassword,
        ); // Navigate to forgot password page
      },
      child: Text(
        'Forgot Password?',
        style: TextStyle(
          color: Colors.blue, // You can replace with a constant color
        ),
      ),
    );
  }
}
