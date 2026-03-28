import 'package:flutter/material.dart';
import 'domain/repositories/auth_repository.dart';
import 'data/repositories/mock_auth_repository.dart';
import 'presentation/login/login_notifier.dart';
import 'presentation/login/login_screen.dart';

void main() {
  // Dependency Injection: Create the concrete implementation
  final authRepository = MockAuthRepository();

  runApp(MyApp(authRepository: authRepository));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;

  const MyApp({super.key, required this.authRepository});

  @override
  Widget build(BuildContext context) {
    // Create the LoginNotifier here and pass it to the LoginScreen
    // In a real app, you might use Provider or another DI framework, 
    // but for this simple setup, we pass it directly.
    final loginNotifier = LoginNotifier(authRepository);

    return MaterialApp(
      title: 'Flutter Clean Architecture Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: LoginScreen(
        authRepository: authRepository,
        notifier: loginNotifier,
      ),
    );
  }
}
