import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_auth_series/app/routes/app_routes.dart';

class DemoMenuPage extends StatelessWidget {
  const DemoMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetX patterns')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ListTile(title: Text('Login', style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(title: const Text('GetView'), onTap: () => Get.toNamed(AppRoutes.loginGetView)),
          ListTile(title: const Text('GetBuilder'), onTap: () => Get.toNamed(AppRoutes.loginGetBuilder)),
          ListTile(title: const Text('Obx'), onTap: () => Get.toNamed(AppRoutes.loginObx)),
          ListTile(title: const Text('GetX'), onTap: () => Get.toNamed(AppRoutes.loginGetX)),
          ListTile(title: const Text('GetWidget'), onTap: () => Get.toNamed(AppRoutes.loginGetWidget)),
          ListTile(title: const Text('Mixed'), onTap: () => Get.toNamed(AppRoutes.loginMixed)),
          const Divider(),
          const ListTile(title: Text('Sign up', style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(title: const Text('GetView'), onTap: () => Get.toNamed(AppRoutes.signupGetView)),
          ListTile(title: const Text('GetBuilder'), onTap: () => Get.toNamed(AppRoutes.signupGetBuilder)),
          ListTile(title: const Text('Obx'), onTap: () => Get.toNamed(AppRoutes.signupObx)),
          ListTile(title: const Text('GetX'), onTap: () => Get.toNamed(AppRoutes.signupGetX)),
          ListTile(title: const Text('GetWidget'), onTap: () => Get.toNamed(AppRoutes.signupGetWidget)),
          ListTile(title: const Text('Mixed'), onTap: () => Get.toNamed(AppRoutes.signupMixed)),
        ],
      ),
    );
  }
}
