import 'package:get/get.dart';
import 'package:getx_auth_series/data/services/auth_service.dart';
import 'package:getx_auth_series/modules/auth/controllers/mixed/login_mixed_controller.dart';

class LoginMixedBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<LoginMixedController>(
      LoginMixedController(authService: Get.find<AuthService>()),
      permanent: false,
    );
  }
}
