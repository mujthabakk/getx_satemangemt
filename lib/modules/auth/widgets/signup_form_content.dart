import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_auth_series/modules/auth/widgets/auth_text_field.dart';
import 'package:getx_auth_series/modules/auth/widgets/primary_button.dart';

class SignupFormContent extends StatelessWidget {
  const SignupFormContent({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.ageController,
    required this.locationController,
    required this.errorMessage,
    required this.isLoading,
    required this.onSignup,
    this.patternLabel,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController ageController;
  final TextEditingController locationController;
  final String errorMessage;
  final bool isLoading;
  final VoidCallback onSignup;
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
            'Sign up',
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
            controller: nameController,
            label: 'Name',
            keyboardType: TextInputType.name,
          ),
          const SizedBox(height: 16),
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
          ),
          const SizedBox(height: 16),
          AuthTextField(
            controller: ageController,
            label: 'Age',
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          AuthTextField(
            controller: locationController,
            label: 'Location',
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
            label: 'Sign up',
            loading: isLoading,
            onPressed: onSignup,
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Already have an account? Login'),
          ),
        ],
      ),
    );
  }
}
