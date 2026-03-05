import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_auth_series/app/routes/app_routes.dart';
import 'package:getx_auth_series/data/services/auth_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Get.find<AuthService>();
    final user = authService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.logout();
              Get.offAllNamed(AppRoutes.menu);
            },
          ),
        ],
      ),
      body: Center(
        child: user != null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Welcome, ${user.name}'),
                  const SizedBox(height: 8),
                  Text(user.email),
                ],
              )
            : const Text('You are logged in'),
      ),
    );
  }
}
