import 'package:get/get.dart';
import 'package:getx_auth_series/data/services/auth_service.dart';
import 'package:getx_auth_series/modules/auth/controllers/obs/signup_obs_controller.dart';

class SignupObsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SignupObsController>(
      SignupObsController(authService: Get.find<AuthService>()),
      permanent: false,
    );
  }
}
