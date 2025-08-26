import 'package:explorist/widgets/button.dart';
import 'package:explorist/widgets/glass_card_widget.dart';
import 'package:explorist/widgets/inputfields.dart';
import 'package:explorist/widgets/logowidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../auth/auth_controller.dart';
import '../../../../constants/app_colors.dart';
import '../../../../routes/app_pages.dart';

class SignUpPage extends StatelessWidget {
  final AuthController controller = Get.find();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmPassCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔹 Background image
          SizedBox.expand(
            child: Image.asset(
              'assets/images/signinpage.jpg',
              fit: BoxFit.cover,
            ),
          ),
          // 🔹 Foreground frosted card form
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 80),
            child: Column(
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
                              return 'Email is required';
                            }
                            if (!value.contains('@')) {
                              return 'Enter a valid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 15),
                        CustomTextInputWidget(
                          controller: passCtrl,
                          label: 'Password',
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 15),
                        CustomTextInputWidget(
                          controller: confirmPassCtrl,
                          label: 'Confirm Password',
                          obscureText: true,
                          validator: (value) {
                            if (value != passCtrl.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        CustomButtonWidget(
                          buttonText: 'Sign Up',
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              controller.signUp(
                                emailCtrl.text.trim(),
                                passCtrl.text.trim(),
                              );
                            }
                          },
                          backgroundColor: AppColors.green,
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: const [
                            Expanded(child: Divider()),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text("OR"),
                            ),
                            Expanded(child: Divider()),
                          ],
                        ),
                        const SizedBox(height: 20),
                        TextButton(
                          onPressed: () => Get.toNamed(AppRoutes.login),
                          child: Text('Already have an account? Sign in'),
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
