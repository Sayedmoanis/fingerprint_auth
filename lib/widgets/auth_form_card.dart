import 'package:flutter/material.dart';

class AuthFormCard extends StatelessWidget {
  final bool isLogin;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmPassword;
  final VoidCallback onSignIn;
  final VoidCallback onForgotPassword;
  final VoidCallback onGoogleSignIn;
  final VoidCallback onFacebookSignIn;
  final VoidCallback onBiometricSignIn;

  const AuthFormCard({
    super.key,
    required this.isLogin,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.onTogglePassword,
    required this.onToggleConfirmPassword,
    required this.onSignIn,
    required this.onForgotPassword,
    required this.onGoogleSignIn,
    required this.onFacebookSignIn,
    required this.onBiometricSignIn,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  isLogin ? "Welcome Back" : "Create Account",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Enter your details below",
                  style: TextStyle(
                    fontSize: 14,
                    color: const Color(0xFF6B7280).withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 24),
                _buildTextField(
                  emailController,
                  "Email Address",
                  Icons.email_outlined,
                  TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                _buildPasswordField(
                  passwordController,
                  "Password",
                  obscurePassword,
                  onTogglePassword,
                ),
                const SizedBox(height: 16),
                if (!isLogin) ...[
                  _buildPasswordField(
                    confirmPasswordController,
                    "Confirm Password",
                    obscureConfirmPassword,
                    onToggleConfirmPassword,
                  ),
                  const SizedBox(height: 16),
                ],
                _buildSignInButton(isLogin, onSignIn),
                const SizedBox(height: 16),
                if (isLogin)
                  Align(
                    alignment: Alignment.center,
                    child: TextButton(
                      onPressed: onForgotPassword,
                      child: const Text(
                        "Forgot your password?",
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                _buildSocialSection(onGoogleSignIn, onFacebookSignIn),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: onBiometricSignIn,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF3F4F6),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.fingerprint, color: Color(0xFF1F2937)),
                  label: const Text(
                    'Sign in with Biometric',
                    style: TextStyle(color: Color(0xFF1F2937), fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon,
    TextInputType type,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: type,
        style: const TextStyle(color: Color(0xFF1F2937), fontSize: 14),
        decoration: InputDecoration(
          hintText: label,
          hintStyle: TextStyle(
            color: const Color(0xFF9CA3AF).withOpacity(0.8),
            fontSize: 14,
          ),
          prefixIcon: Icon(icon, color: const Color(0xFF6B7280), size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField(
    TextEditingController controller,
    String label,
    bool obscure,
    VoidCallback onToggle,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        style: const TextStyle(color: Color(0xFF1F2937), fontSize: 14),
        decoration: InputDecoration(
          hintText: label,
          hintStyle: TextStyle(
            color: const Color(0xFF9CA3AF).withOpacity(0.8),
            fontSize: 14,
          ),
          prefixIcon: const Icon(
            Icons.lock_outline,
            color: Color(0xFF6B7280),
            size: 20,
          ),
          suffixIcon: GestureDetector(
            onTap: onToggle,
            child: Icon(
              obscure ? Icons.visibility_off : Icons.visibility,
              color: const Color(0xFF6B7280),
              size: 20,
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildSignInButton(bool isLogin, VoidCallback onSignIn) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFFD946EF)],
        ),
      ),
      child: ElevatedButton(
        onPressed: onSignIn,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          isLogin ? 'Sign In' : 'Create Account',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildSocialSection(VoidCallback onGoogle, VoidCallback onFacebook) {
    return Column(
      children: [
        Text(
          "Or sign in with",
          style: TextStyle(
            color: const Color(0xFF6B7280).withOpacity(0.7),
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildSocialButton("Google", Icons.language, onGoogle),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSocialButton("Facebook", Icons.facebook, onFacebook),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(
    String label,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        side: const BorderSide(color: Color(0xFFE5E7EB), width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon: Icon(icon, color: const Color(0xFF1F2937), size: 18),
      label: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF1F2937),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
