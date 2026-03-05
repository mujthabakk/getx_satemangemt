import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_auth_series/app/routes/app_routes.dart';
import 'package:getx_auth_series/modules/auth/widgets/auth_text_field.dart';
import 'package:getx_auth_series/modules/auth/widgets/primary_button.dart';

class LoginFormContent extends StatelessWidget {
  const LoginFormContent({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.errorMessage,
    required this.isLoading,
    required this.onLogin,
    this.patternLabel,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final String errorMessage;
  final bool isLoading;
  final VoidCallback onLogin;
  final String? patternLabel;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Login',
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          if (patternLabel != null) ...[
            const SizedBox(height: 8),
            Text(
              patternLabel!,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 24),
          AuthTextField(
            controller: emailController,
            label: 'Email',
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          AuthTextField(
            controller: passwordController,
            label: 'Password',
            obscureText: true,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 8),
          if (errorMessage.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                errorMessage,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          PrimaryButton(
            label: 'Login',
            loading: isLoading,
            onPressed: onLogin,
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () => Get.toNamed(AppRoutes.signup),
            child: const Text('Create account'),
          ),
        ],
      ),
    );
  }
}
