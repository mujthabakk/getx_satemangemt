import 'package:get/get.dart';
import 'package:getx_auth_series/data/services/auth_service.dart';
import 'package:getx_auth_series/modules/auth/controllers/obs/login_obs_controller.dart';

class LoginObsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<LoginObsController>(
      LoginObsController(authService: Get.find<AuthService>()),
      permanent: false,
    );
  }
}
