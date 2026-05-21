import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/app_colors.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../app.dart';
import 'signup_screen.dart';
import 'main_shell.dart';

class PotatoLoginPage extends StatefulWidget {
  const PotatoLoginPage({super.key});

  @override
  State<PotatoLoginPage> createState() => _PotatoLoginPageState();
}

class _PotatoLoginPageState extends State<PotatoLoginPage> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('validation_phone'.tr()),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }
    if (_passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('validation_password'.tr()),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // Successful login — navigate to home
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.language,
                color: AppColors.potatoPrimary),
            onPressed: () {
              if (context.locale.languageCode == 'en') {
                context.setLocale(const Locale('ar'));
              } else {
                context.setLocale(const Locale('en'));
              }
            },
          ),
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: AppColors.potatoPrimary,
            ),
            onPressed: () {
              MyApp.of(context)?.toggleTheme();
            },
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Image.asset(
                'assets/images/logo.png',
                width: 140,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color:
                          AppColors.potatoPrimary.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.eco,
                      size: 60,
                      color: AppColors.potatoPrimary,
                    ),
                  );
                },
              ).animate().fadeIn(duration: 600.ms).scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.0, 1.0),
                    duration: 600.ms,
                  ),
              const SizedBox(height: 40),

              // Phone field
              AppTextField(
                hintTextKey: 'potato_number',
                prefixIcon: Icons.phone,
                controller: _phoneController,
                keyboardType: TextInputType.phone,
              ).animate(delay: 200.ms).fadeIn(duration: 400.ms).slideX(
                    begin: -0.1,
                    end: 0,
                    duration: 400.ms,
                  ),
              const SizedBox(height: 15),

              // Password field
              AppTextField(
                hintTextKey: 'potato_password',
                prefixIcon: Icons.lock,
                isPassword: true,
                controller: _passwordController,
              ).animate(delay: 300.ms).fadeIn(duration: 400.ms).slideX(
                    begin: -0.1,
                    end: 0,
                    duration: 400.ms,
                  ),
              const SizedBox(height: 25),

              // Login button
              PrimaryButton(
                textKey: 'potato_in',
                onPressed: _handleLogin,
              ).animate(delay: 400.ms).fadeIn(duration: 400.ms).slideY(
                    begin: 0.2,
                    end: 0,
                    duration: 400.ms,
                  ),
              const SizedBox(height: 20),

              Text(
                'or'.tr(),
                style: const TextStyle(color: AppColors.potatoPrimary),
              ),
              const SizedBox(height: 20),

              // Continue with Potato button
              OutlinedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const MainShell()),
                  );
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  side: const BorderSide(color: AppColors.potatoPrimary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      '🥔',
                      style: TextStyle(fontSize: 20),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'continue_potato'.tr(),
                      style: const TextStyle(
                        color: AppColors.potatoPrimary,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ).animate(delay: 500.ms).fadeIn(duration: 400.ms),
              const SizedBox(height: 25),

              // Sign-up link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('no_potato'.tr()),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const PotatoSignUpPage()),
                      );
                    },
                    child: Text(
                      'potato_up'.tr(),
                      style: const TextStyle(
                        color: AppColors.potatoPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ).animate(delay: 600.ms).fadeIn(duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}
