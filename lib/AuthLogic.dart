import 'auth_service.dart';

class AuthLogic {
  final AuthService authService;

  AuthLogic(this.authService);

  Future<String> login(String email, String password) async {
    try {
      bool success = await authService.signIn(email, password);
      if (success) {
        return 'Login successful';
      } else {
        return 'Invalid credentials';
      }
    } catch (e) {
      return 'Error: $e';
    }
  }
}
