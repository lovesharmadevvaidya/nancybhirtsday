
import 'package:flutter/material.dart';
import 'package:rank_rusher/src/auth/services/auth_service.dart';
import 'package:rank_rusher/src/user/screens/home_screen.dart';
import 'package:rank_rusher/src/widgets/common/custom_button.dart';
import 'package:rank_rusher/src/widgets/common/custom_textfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final AuthService _authService = AuthService();

  void _signup() async {
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    String? result = await _authService.signUp(
      email: _emailController.text,
      password: _passwordController.text,
      name: _nameController.text,
    );

    if (result == 'Success') {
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
      appBar: AppBar(title: const Text('Sign Up')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Create Account', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 16),
              CustomTextField(controller: _nameController, labelText: 'Name'),
              const SizedBox(height: 16),
              CustomTextField(controller: _emailController, labelText: 'Email'),
              const SizedBox(height: 16),
              CustomTextField(controller: _passwordController, labelText: 'Password', obscureText: true),
              const SizedBox(height: 24),
              CustomButton(onPressed: _signup, text: 'Sign Up'),
            ],
          ),
        ),
      ),
    );
  }
}
