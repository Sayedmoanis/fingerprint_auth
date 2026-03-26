import 'package:authapp/biometric_helper.dart';
import 'package:authapp/widgets/auth_app_header.dart';
import 'package:authapp/widgets/auth_form_card.dart';
import 'package:flutter/material.dart';

import 'bank_account_view.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool isLogin = true;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: AppTheme.gradientDecoration,
        child: SafeArea(
          child: Column(
            children: [
              AuthAppHeader(
                isLogin: isLogin,
                onToggle: () {
                  setState(() => isLogin = !isLogin);
                  _clearFields();
                },
              ),
              AuthFormCard(
                isLogin: isLogin,
                emailController: _emailController,
                passwordController: _passwordController,
                confirmPasswordController: _confirmPasswordController,
                obscurePassword: _obscurePassword,
                obscureConfirmPassword: _obscureConfirmPassword,
                onTogglePassword: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                onToggleConfirmPassword: () => setState(
                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                ),
                onSignIn: _handleAuth,
                onForgotPassword: _handleForgotPassword,
                onGoogleSignIn: _handleGoogleSignIn,
                onFacebookSignIn: _handleFacebookSignIn,
                onBiometricSignIn: goToBankAccount,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _clearFields() {
    _emailController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
  }

  void _handleAuth() {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showSnackBar('Please fill in all fields', AppColors.errorColor);
      return;
    }
    if (!isLogin &&
        _passwordController.text != _confirmPasswordController.text) {
      _showSnackBar('Passwords do not match', AppColors.errorColor);
      return;
    }
    _showSnackBar(
      isLogin ? 'Sign in successful!' : 'Account created successfully!',
      AppColors.successColor,
    );
  }

  void _handleForgotPassword() =>
      _showSnackBar('Password reset link sent', AppColors.successColor);
  void _handleGoogleSignIn() =>
      _showSnackBar('Google sign in clicked', AppColors.successColor);
  void _handleFacebookSignIn() =>
      _showSnackBar('Facebook sign in clicked', AppColors.successColor);

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message), backgroundColor: color));
  }

  Future<void> goToBankAccount() async {
    if (!await BiometricHelper.isDeviceSupprted()) {
      _showSnackBar('Device does not support biometrics', AppColors.errorColor);
      return;
    }
    final availableBiometrics = await BiometricHelper.getAvailableBioMetric();
    if (availableBiometrics.isEmpty) {
      _showSnackBar('No biometrics available', AppColors.errorColor);
      return;
    }
    final isAuthenticated = await BiometricHelper.authenticate();
    if (isAuthenticated) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => BankAccountView()),
      );
    }
  }
}
