import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/lingoflow_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.translate_rounded, size: 60, color: LingoFlowColors.primaryBlue),
              const SizedBox(height: 24),
              const Text("Welcome Back!", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const Text("Continue your journey to fluency.", style: TextStyle(color: LingoFlowColors.textSecondary, fontSize: 16)),
              const SizedBox(height: 48),
              _buildTextField("Email Address", Icons.email_outlined),
              const SizedBox(height: 16),
              _buildTextField("Password", Icons.lock_outline, isPassword: true),
              const Align(
                alignment: Alignment.centerRight,
                child: TextButton(onPressed: null, child: Text("Forgot Password?")),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => context.go('/dashboard'),
                  child: const Text("Sign In"),
                ),
              ),
              const SizedBox(height: 24),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("OR")),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 24),
              _buildSocialButton("Continue with Google", FontAwesomeIcons.google),
              const SizedBox(height: 16),
              _buildSocialButton("Continue with Apple", FontAwesomeIcons.apple),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: LingoFlowColors.primaryBlue),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        filled: true,
        fillColor: LingoFlowColors.cardBackground,
      ),
    );
  }

  Widget _buildSocialButton(String label, IconData icon) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: null,
        icon: Icon(icon, size: 18),
        label: Text(label, style: const TextStyle(color: LingoFlowColors.textMain)),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }
}
