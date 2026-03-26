import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AuthHeader extends StatelessWidget {
  final bool isLogin;

  const AuthHeader({super.key, required this.isLogin});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Logo/Icon
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.overlayMedium,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.security_rounded,
            size: 50,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 24),

        // Title
        Text(
          isLogin ? "Welcome Back!" : "Create Account",
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),

        // Subtitle
        Text(
          isLogin
              ? "Sign in to your account"
              : "Join us and secure your account",
          style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
