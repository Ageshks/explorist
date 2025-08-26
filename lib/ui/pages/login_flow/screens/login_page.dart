// import 'package:explorist/ui/pages/login_flow/widgets/button.dart';
// import 'package:explorist/ui/pages/login_flow/widgets/glass_card_widget.dart';
// import 'package:explorist/ui/pages/login_flow/widgets/inputfields.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../../auth/auth_controller.dart';
// import 'package:explorist/ui/pages/login_flow/widgets/logowidget.dart';
// import 'package:explorist/ui/pages/login_flow/widgets/forgot_password.dart';
// import 'package:explorist/ui/pages/login_flow/widgets/social_login.dart';
// import '../../../../constants/app_colors.dart';
// import '../../../../routes/app_pages.dart'; // Import routes for navigation

// class LoginPage extends StatelessWidget {
//   final AuthController _authController = Get.find<AuthController>();

//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();

//   LoginPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // 🔹 Background Image
//           SizedBox.expand(
//             child: Image.asset('assets/images/bck.jpeg', fit: BoxFit.cover),
//           ),
//           // 🔹 Foreground Glass Form
//           SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 80),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 LogoWidget(),
//                 const SizedBox(height: 40),
//                 GlassCardWidget(
//                   child: Form(
//                     // 🔸 Form wrapper
//                     key: _formKey,
//                     child: Column(
//                       children: [
//                         CustomTextInputWidget(
//                           controller: emailController,
//                           label: 'Email',
//                           keyboardType: TextInputType.emailAddress,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Email is required';
//                             }
//                             if (!value.contains('@')) {
//                               return 'Enter a valid email';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 15),
//                         CustomTextInputWidget(
//                           controller: passwordController,
//                           label: 'Password',
//                           obscureText: true,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Password is required';
//                             }
//                             if (value.length < 6) {
//                               return 'Password must be at least 6 characters';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 20),
//                         CustomButtonWidget(
//                           buttonText: 'Log In',
//                           onPressed: () {
//                             if (_formKey.currentState!.validate()) {
//                               final email = emailController.text.trim();
//                               final password = passwordController.text.trim();
//                               _authController.signIn(email, password);
//                             }
//                           },
//                           backgroundColor: AppColors.blue,
//                         ),
//                         const SizedBox(height: 15),
//                         ForgotPasswordWidget(),
//                         const SizedBox(height: 15),
//                         // Transparent "Sign Up" button to navigate to sign up page
//                         TextButton(
//                           onPressed: () {
//                             Get.toNamed(
//                               AppRoutes.signup,
//                             ); // Navigate to sign up page
//                           },
//                           child: Text(
//                             'Don\'t have an account? Sign Up',
//                             style: TextStyle(
//                               color:
//                                   AppColors
//                                       .blue, // Text color for the transparent button
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         Row(
//                           children: const [
//                             Expanded(child: Divider()),
//                             Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 10),
//                               child: Text("OR"),
//                             ),
//                             Expanded(child: Divider()),
//                           ],
//                         ),
//                         const SizedBox(height: 10),
//                         SocialLoginButton(
//                           text: 'Continue with Google',
//                           imageAssetPath: 'assets/images/logo.png',
//                           onPressed: () {
//                             // Handle Google login
//                           },
//                           backgroundColor: AppColors.blue,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:explorist/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../auth/auth_controller.dart';
import '../../../../constants/app_colors.dart';
import '../../../../routes/app_pages.dart';
import 'package:explorist/widgets/button.dart';
import 'package:explorist/widgets/glass_card_widget.dart';
import 'package:explorist/widgets/logowidget.dart';
import 'package:explorist/widgets/forgot_password.dart';
import 'package:explorist/widgets/social_login.dart';

class LoginPage extends StatelessWidget {
  final AuthController _authController = Get.find<AuthController>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔹 Background Image
          SizedBox.expand(
            child: Image.asset('assets/images/bck.jpeg', fit: BoxFit.cover),
          ),
          // 🔹 Foreground Glass Form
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
                        CustomTextBox(
                          label: 'Your Email',
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          borderColor: AppColors.blue,
                          labelColor: Colors.grey,
                          textColor: AppColors.black,
                          // validator: (value) {
                          //   if (value == null || value.isEmpty) {
                          //     return 'Email is required';
                          //   }
                          //   if (!value.contains('@')) {
                          //     return 'Enter a valid email';
                          //   }
                          //   return null;
                          // },
                        ),
                        const SizedBox(height: 15),
                        CustomTextBox(
                          label: 'Password',
                          controller: passwordController,
                          obscureText: true,
                          borderColor: AppColors.blue,
                          labelColor: Colors.grey,
                          textColor: AppColors.black,
                          // validator: (value) {
                          //   if (value == null || value.isEmpty) {
                          //     return 'Password is required';
                          //   }
                          //   if (value.length < 6) {
                          //     return 'Password must be at least 6 characters';
                          //   }
                          //   return null;
                          // },
                        ),
                        const SizedBox(height: 20),
                        CustomButtonWidget(
                          buttonText: 'Log In',
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              final email = emailController.text.trim();
                              final password = passwordController.text.trim();
                              _authController.signIn(email, password);
                            }
                          },
                          backgroundColor: AppColors.blue,
                        ),
                        const SizedBox(height: 15),
                        ForgotPasswordWidget(),
                        const SizedBox(height: 15),
                        TextButton(
                          onPressed: () {
                            Get.toNamed(AppRoutes.signup);
                          },
                          child: Text(
                            'Don\'t have an account? Sign Up',
                            style: TextStyle(
                              color: AppColors.blue,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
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
                        const SizedBox(height: 10),
                        SocialLoginButton(
                          text: 'Continue with Google',
                          imageAssetPath: 'assets/images/logo.png',
                          onPressed: () {
                            // Handle Google login
                          },
                          backgroundColor: AppColors.blue,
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
