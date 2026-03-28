import 'package:flutter/material.dart';
import '../../domain/repositories/auth_repository.dart';
import '../home/home_screen.dart';
import 'login_notifier.dart';

class LoginScreen extends StatefulWidget {
  final AuthRepository authRepository;
  final LoginNotifier notifier;

  const LoginScreen({
    super.key,
    required this.authRepository,
    required this.notifier,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.notifier.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    widget.notifier.removeListener(_onStateChanged);
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onStateChanged() {
    if (widget.notifier.isSuccess) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => HomeScreen(
            email: _emailController.text,
            authRepository: widget.authRepository,
          ),
        ),
      );
    } else if (widget.notifier.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.notifier.errorMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              key: const Key('emailField'),
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            TextField(
              key: const Key('passwordField'),
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 24),
            widget.notifier.isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    key: const Key('loginButton'),
                    onPressed: () {
                      widget.notifier.login(
                        _emailController.text,
                        _passwordController.text,
                      );
                    },
                    child: const Text('Login'),
                  ),
          ],
        ),
      ),
    );
  }
}
