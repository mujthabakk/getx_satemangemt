import 'package:get/get.dart';
import 'package:getx_auth_series/data/services/auth_service.dart';
import 'package:getx_auth_series/modules/auth/controllers/update/signup_update_controller.dart';

class SignupUpdateBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SignupUpdateController>(
      SignupUpdateController(authService: Get.find<AuthService>()),
      permanent: false,
    );
  }
}
