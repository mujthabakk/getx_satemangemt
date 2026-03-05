import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_auth_series/app/routes/app_routes.dart';
import 'package:getx_auth_series/modules/auth/controllers/obs/login_obs_controller.dart';
import 'package:getx_auth_series/modules/auth/widgets/auth_text_field.dart';
import 'package:getx_auth_series/modules/auth/widgets/primary_button.dart';

class LoginFormBody extends StatefulWidget {
  const LoginFormBody({super.key, required this.controller});

  final LoginObsController controller;

  @override
  State<LoginFormBody> createState() => _LoginFormBodyState();
}

class _LoginFormBodyState extends State<LoginFormBody> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final GlobalKey<FormState> _formKey;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _formKey = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Login',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              AuthTextField(
                controller: _emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              AuthTextField(
                controller: _passwordController,
                label: 'Password',
                obscureText: true,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 8),
              if (widget.controller.errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    widget.controller.errorMessage,
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ),
              PrimaryButton(
                label: 'Login',
                loading: widget.controller.isLoading,
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    await widget.controller.login(
                      _emailController.text.trim(),
                      _passwordController.text,
                    );
                  }
                },
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Get.toNamed(AppRoutes.signup),
                child: const Text('Create account'),
              ),
            ],
          ),
        ));
  }
}
