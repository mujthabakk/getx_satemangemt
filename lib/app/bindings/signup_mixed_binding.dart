import 'package:get/get.dart';
import 'package:getx_auth_series/data/services/auth_service.dart';
import 'package:getx_auth_series/modules/auth/controllers/mixed/signup_mixed_controller.dart';

class SignupMixedBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SignupMixedController>(
      SignupMixedController(authService: Get.find<AuthService>()),
      permanent: false,
    );
  }
}
