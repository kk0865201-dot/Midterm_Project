import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/app_colors.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../app.dart';

class PotatoSignUpPage extends StatefulWidget {
  const PotatoSignUpPage({super.key});

  @override
  State<PotatoSignUpPage> createState() => _PotatoSignUpPageState();
}

class _PotatoSignUpPageState extends State<PotatoSignUpPage> {
  bool isChecked = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _handleSendOTP() {
    // Validate name
    if (_nameController.text.trim().isEmpty) {
      _showError('validation_name'.tr());
      return;
    }
    // Validate phone
    if (_phoneController.text.trim().isEmpty) {
      _showError('validation_phone'.tr());
      return;
    }
    // Validate password
    if (_passwordController.text.trim().isEmpty) {
      _showError('validation_password'.tr());
      return;
    }
    // Validate password match
    if (_passwordController.text != _confirmPasswordController.text) {
      _showError('validation_password_match'.tr());
      return;
    }
    // Validate terms
    if (!isChecked) {
      _showError('validation_terms'.tr());
      return;
    }

    // Success
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('otp_sent_success'.tr()),
        backgroundColor: Colors.green,
      ),
    );

    // Navigate back to login after delay
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'potato_up'.tr(),
              style: const TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold),
            ).animate().fadeIn(duration: 400.ms).slideX(
                  begin: -0.1,
                  end: 0,
                  duration: 400.ms,
                ),
            const SizedBox(height: 30),

            // Full name
            AppTextField(
              hintTextKey: 'potato_name',
              prefixIcon: Icons.person,
              controller: _nameController,
            ).animate(delay: 100.ms).fadeIn(duration: 400.ms).slideX(
                  begin: -0.1,
                  end: 0,
                  duration: 400.ms,
                ),
            const SizedBox(height: 15),

            // Phone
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

            // Password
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
            const SizedBox(height: 15),

            // Confirm password
            AppTextField(
              hintTextKey: 'confirm_potato_password',
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              controller: _confirmPasswordController,
            ).animate(delay: 400.ms).fadeIn(duration: 400.ms).slideX(
                  begin: -0.1,
                  end: 0,
                  duration: 400.ms,
                ),
            const SizedBox(height: 15),

            // Email (optional)
            AppTextField(
              hintTextKey: 'potato_mail',
              prefixIcon: Icons.email,
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
            ).animate(delay: 500.ms).fadeIn(duration: 400.ms).slideX(
                  begin: -0.1,
                  end: 0,
                  duration: 400.ms,
                ),
            const SizedBox(height: 20),

            // Terms checkbox
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  activeColor: AppColors.potatoPrimary,
                  onChanged: (bool? value) {
                    setState(() {
                      isChecked = value ?? false;
                    });
                  },
                ),
                Expanded(
                  child: Text(
                    'agree_terms'.tr(),
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ).animate(delay: 600.ms).fadeIn(duration: 400.ms),
            const SizedBox(height: 25),

            // Send OTP button
            PrimaryButton(
              textKey: 'send_otp',
              onPressed: _handleSendOTP,
            ).animate(delay: 700.ms).fadeIn(duration: 400.ms).slideY(
                  begin: 0.2,
                  end: 0,
                  duration: 400.ms,
                ),
            const SizedBox(height: 25),

            // Login link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('already_have'.tr()),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'potato_in'.tr(),
                    style: const TextStyle(
                      color: AppColors.potatoPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ).animate(delay: 800.ms).fadeIn(duration: 400.ms),
          ],
        ),
      ),
    );
  }
}
