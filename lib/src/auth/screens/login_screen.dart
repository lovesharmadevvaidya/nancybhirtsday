import 'package:flutter/material.dart';
import 'package:rank_rusher/src/admin/screens/admin_home_screen.dart';
import 'package:rank_rusher/src/auth/screens/signup_screen.dart';
import 'package:rank_rusher/src/auth/services/auth_service.dart';
import 'package:rank_rusher/src/user/screens/home_screen.dart';
import 'package:rank_rusher/src/widgets/common/custom_button.dart';
import 'package:rank_rusher/src/widgets/common/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  void _login() async {
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    String? result = await _authService.login(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (result == 'admin') {
      navigator.pushReplacement(
        MaterialPageRoute(builder: (context) => const AdminHomeScreen()),
      );
    } else if (result == 'user') {
      navigator.pushReplacement(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      scaffoldMessenger.showSnackBar(
        SnackBar(content: Text(result ?? 'An error occurred')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Welcome Back!', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 16),
              CustomTextField(controller: _emailController, labelText: 'Email'),
              const SizedBox(height: 16),
              CustomTextField(controller: _passwordController, labelText: 'Password', obscureText: true),
              const SizedBox(height: 24),
              CustomButton(onPressed: _login, text: 'Login'),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  // Guest login logic
                },
                child: const Text('Continue as Guest'),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupScreen()));
                    },
                    child: const Text('Sign Up'),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
