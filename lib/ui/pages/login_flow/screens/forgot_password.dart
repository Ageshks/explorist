import 'package:explorist/widgets/button.dart';
import 'package:explorist/widgets/glass_card_widget.dart';
import 'package:explorist/widgets/inputfields.dart';
import 'package:explorist/widgets/logowidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../auth/auth_controller.dart';
import '../../../../constants/app_colors.dart';
import '../../../../routes/app_pages.dart'; // Import routes for navigation

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final AuthController controller = Get.find();
  final emailCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔹 Background image
          SizedBox.expand(
            child: Image.asset(
              'assets/images/bck.jpeg', // or use another background
              fit: BoxFit.cover,
            ),
          ),
          // 🔹 Foreground glass card content
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 80),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LogoWidget(),
                const SizedBox(height: 40),
                GlassCardWidget(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        CustomTextInputWidget(
                          controller: emailCtrl,
                          label: 'Email',
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            if (!value.contains('@')) {
                              return 'Enter a valid email';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 20),
                        CustomButtonWidget(
                          buttonText: 'Send Reset Email',
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              controller.resetPassword(emailCtrl.text.trim());
                            }
                          },
                          backgroundColor: AppColors.green,
                        ),
                        const SizedBox(height: 20),
                        // Transparent "Know your password?" button to navigate to login page
                        TextButton(
                          onPressed: () {
                            Get.toNamed(
                              AppRoutes.login,
                            ); // Navigate to login page
                          },
                          child: Text(
                            'Know your password? Login',
                            style: TextStyle(
                              color:
                                  AppColors
                                      .blue, // Text color for the transparent button
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
