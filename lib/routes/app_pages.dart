import 'package:explorist/auth/auth_binding.dart';
import 'package:explorist/ui/pages/login_flow/screens/forgot_password.dart';
import 'package:explorist/ui/pages/login_flow/screens/login_page.dart';
import 'package:explorist/ui/pages/login_flow/screens/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'dart:async';

// Update your AppRoutes class
class AppRoutes {
  static const splash = '/'; // Make splash the initial route
  static const login = '/login';
  static const signup = '/signup';
  static const forgotPassword = '/forgot';
  static const home = '/home';
}

// Update your AppPages class
class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => SplashScreen()),
    GetPage(name: AppRoutes.login, page: () => LoginPage()),
    GetPage(name: AppRoutes.signup, page: () => SignUpPage()),
    GetPage(name: AppRoutes.forgotPassword, page: () => ForgotPasswordPage()),
  ];
}

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: AuthBinding(),
      getPages: AppPages.routes,
      initialRoute: AppRoutes.splash, // Set splash as initial route
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Timer(const Duration(seconds: 3), () {
      // Navigate to login screen after splash
      Get.offNamed(AppRoutes.login);
    });

    return Scaffold(
      backgroundColor: Colors.deepPurple, // Customize to match your app theme
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.explore, size: 80, color: Colors.white),
            const SizedBox(height: 30),
            DefaultTextStyle(
              style: const TextStyle(
                fontSize: 40.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              child: AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText(
                    'Explorist',
                    speed: const Duration(milliseconds: 200),
                  ),
                ],
                totalRepeatCount: 1,
                pause: const Duration(milliseconds: 1000),
                displayFullTextOnTap: true,
              ),
            ),
            const SizedBox(height: 20),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
