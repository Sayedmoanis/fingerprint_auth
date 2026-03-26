import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AuthToggle extends StatelessWidget {
  final bool isLogin;
  final VoidCallback onToggle;

  const AuthToggle({super.key, required this.isLogin, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          isLogin ? "Don't have an account? " : "Already have an account? ",
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
        GestureDetector(
          onTap: onToggle,
          child: Text(
            isLogin ? "Sign up" : "Sign in",
            style: const TextStyle(
              color: AppColors.accentColor,
              fontSize: 13,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
