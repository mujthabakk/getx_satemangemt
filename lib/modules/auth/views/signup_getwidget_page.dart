import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_auth_series/modules/auth/controllers/obs/signup_obs_controller.dart';
import 'package:getx_auth_series/modules/auth/widgets/signup_form_content.dart';

class SignupGetWidgetPage extends GetWidget<SignupObsController> {
  const SignupGetWidgetPage({super.key});

  @override
  SignupObsController get controller => Get.find<SignupObsController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: _SignupFormStateful(controller: controller, patternLabel: 'GetWidget'),
        ),
      ),
    );
  }
}

class _SignupFormStateful extends StatefulWidget {
  const _SignupFormStateful({required this.controller, this.patternLabel});

  final SignupObsController controller;
  final String? patternLabel;

  @override
  State<_SignupFormStateful> createState() => _SignupFormStatefulState();
}

class _SignupFormStatefulState extends State<_SignupFormStateful> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _ageController;
  late final TextEditingController _locationController;
  late final GlobalKey<FormState> _formKey;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _ageController = TextEditingController();
    _locationController = TextEditingController();
    _formKey = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _ageController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => SignupFormContent(
          formKey: _formKey,
          nameController: _nameController,
          emailController: _emailController,
          passwordController: _passwordController,
          ageController: _ageController,
          locationController: _locationController,
          errorMessage: widget.controller.errorMessage,
          isLoading: widget.controller.isLoading,
          patternLabel: widget.patternLabel,
          onSignup: () async {
            if (_formKey.currentState?.validate() ?? false) {
              final age = int.tryParse(_ageController.text.trim());
              if (age == null) {
                Get.snackbar('Error', 'Enter a valid age');
                return;
              }
              await widget.controller.signup(
                email: _emailController.text.trim(),
                password: _passwordController.text,
                name: _nameController.text.trim(),
                age: age,
                location: _locationController.text.trim(),
              );
            }
          },
        ));
  }
}
