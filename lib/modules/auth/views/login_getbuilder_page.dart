import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_auth_series/modules/auth/controllers/update/login_update_controller.dart';
import 'package:getx_auth_series/modules/auth/widgets/login_form_content.dart';

class LoginGetBuilderPage extends StatelessWidget {
  const LoginGetBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: GetBuilder<LoginUpdateController>(
            builder: (c) => _LoginFormStateful(controller: c, patternLabel: 'GetBuilder'),
          ),
        ),
      ),
    );
  }
}

class _LoginFormStateful extends StatefulWidget {
  const _LoginFormStateful({required this.controller, this.patternLabel});

  final LoginUpdateController controller;
  final String? patternLabel;

  @override
  State<_LoginFormStateful> createState() => _LoginFormStatefulState();
}

class _LoginFormStatefulState extends State<_LoginFormStateful> {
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
    return LoginFormContent(
      formKey: _formKey,
      emailController: _emailController,
      passwordController: _passwordController,
      errorMessage: widget.controller.errorMessage,
      isLoading: widget.controller.isLoading,
      patternLabel: widget.patternLabel,
      onLogin: () async {
        if (_formKey.currentState?.validate() ?? false) {
          await widget.controller.login(
            _emailController.text.trim(),
            _passwordController.text,
          );
        }
      },
    );
  }
}
