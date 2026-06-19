import 'package:flutter/material.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_account_screen.dart';
import '../screens/auth/forget_password_screen.dart';
import '../screens/auth/verification_screen.dart';
import '../screens/auth/reset_password_screen.dart';
import '../screens/auth/update_password_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/splash/splash_screen.dart';
class AppRoutes {
  static const String login = '/';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String verification = '/verification';
  static const String resetPassword = '/reset-password';
  static const String updatePassword = '/update-password';
  static const String home = '/home';
  static const String splash = "/splash";

  static Map<String, WidgetBuilder> get routes => {
    login: (_) => const LoginScreen(),
    register: (_) => const RegisterAccountScreen(),
    forgotPassword: (_) => const ForgotPasswordScreen(),
    verification: (_) => const VerificationScreen(),
    resetPassword: (_) => const ResetPasswordScreen(),
    updatePassword: (_) => const UpdatePasswordScreen(),
    home: (_) => HomeScreen(userName: '',),
    splash: (_) => const SplashScreen(),
  };
}
