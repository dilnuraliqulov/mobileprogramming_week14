import 'package:flutter_test/flutter_test.dart';
import 'package:mobileprogramming14/AuthLogic.dart';
import 'package:mobileprogramming14/auth_service.dart';

class FakeAuthServiceSuccess implements AuthService {
  @override
  Future<bool> signIn(String email, String password) async {
    return true;
  }
}

class FakeAuthServiceFailure implements AuthService {
  @override
  Future<bool> signIn(String email, String password) async {
    return false;
  }
}

void main() {
  group('AuthLogic', () {
    test('returns success message when login succeeds', () async {
      final authLogic = AuthLogic(FakeAuthServiceSuccess());

      final result = await authLogic.login('test@example.com', 'password');

      expect(result, 'Login successful');
    });

    test('returns invalid credentials message when login fails', () async {
      final authLogic = AuthLogic(FakeAuthServiceFailure());

      final result = await authLogic.login('test@example.com', 'wrong');

      expect(result, 'Invalid credentials');
    });

    test('returns error message when exception is thrown', () async {
      final authLogic = AuthLogic(ExceptionAuthService());

      final result = await authLogic.login('test@example.com', 'password');

      expect(result.startsWith('Error:'), true);
    });
  });
}

// Fake AuthService to throw exception
class ExceptionAuthService implements AuthService {
  @override
  Future<bool> signIn(String email, String password) {
    throw Exception('Network error');
  }
}
