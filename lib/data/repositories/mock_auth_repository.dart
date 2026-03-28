import '../../domain/repositories/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  @override
  Future<bool> signIn(String email, String password) async {
    // Simulate 1-second network delay
    await Future.delayed(const Duration(seconds: 1));

    // Success if email is 'test@example.com' and password is 'password123'
    if (email == 'test@example.com' && password == 'password123') {
      return true;
    } else {
      return false;
    }
  }
}
