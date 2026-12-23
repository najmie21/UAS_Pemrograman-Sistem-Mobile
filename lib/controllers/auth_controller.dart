import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../services/auth_service.dart';
import '../services/notification_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  User? get currentUser => _authService.currentUser;

  void checkSession() async {
    await Future.delayed(const Duration(seconds: 2));
    if (_authService.currentUser != null) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }

  Future<void> logout() async {
    await NotificationService.cancelReminder();
    await _authService.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}