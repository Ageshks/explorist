import 'package:get/get.dart';
import 'auth_service.dart';
import '../routes/app_pages.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  Future<void> signIn(String email, String password) async {
    try {
      final isLoggedIn = await _authService.signInWithEmail(email, password);
      if (isLoggedIn) {
        Get.offAllNamed(AppRoutes.home);
      } else {
        Get.snackbar("Error", "Invalid email or password.");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> signUp(String email, String password) async {
    try {
      final isSignedUp = await _authService.signUpWithEmail(email, password);
      if (isSignedUp) {
        Get.offAllNamed(AppRoutes.home);
      } else {
        Get.snackbar("Error", "Sign-up failed.");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      await _authService.resetPassword(email);
      Get.back();
      Get.snackbar("Success", "Password reset email sent.");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      final isGoogleSignInSuccessful = await _authService.signInWithGoogle();
      if (isGoogleSignInSuccessful) {
        Get.offAllNamed(AppRoutes.home);
      } else {
        Get.snackbar("Error", "Google sign-in failed.");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
