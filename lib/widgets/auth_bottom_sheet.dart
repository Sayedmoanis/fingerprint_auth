import 'package:flutter/material.dart';

class AuthBottomSheet extends StatelessWidget {
  final bool isLogin;
  final String title;
  final String subtitle;
  final bool isLoadingEmail;
  final bool isLoadingGoogle;
  final bool isLoadingFacebook;

  const AuthBottomSheet({
    super.key,
    required this.isLogin,
    required this.title,
    required this.subtitle,
    this.isLoadingEmail = false,
    this.isLoadingGoogle = false,
    this.isLoadingFacebook = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 8),

              // Subtitle
              Text(
                subtitle,
                style: const TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
              ),
              const SizedBox(height: 24),

              // Form fields (placeholder - will be passed from parent)
              // This will be populated by parent widget
            ],
          ),
        ),
      ),
    );
  }
}
