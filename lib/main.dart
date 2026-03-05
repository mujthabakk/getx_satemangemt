import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_auth_series/app/bindings/initial_binding.dart';
import 'package:getx_auth_series/app/routes/app_pages.dart';

void main() {
  runApp(const GetXAuthApp());
}

class GetXAuthApp extends StatelessWidget {
  const GetXAuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'GetX Auth',
      initialBinding: InitialBinding(),
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // One type: GetView + binding. Other options: Get.put in page, Get.find, GetBuilder.
    );
  }
}
