import 'package:get/get.dart';
import 'package:getx_auth_series/data/services/auth_service.dart';
import 'package:getx_auth_series/modules/auth/controllers/update/login_update_controller.dart';

class LoginUpdateBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<LoginUpdateController>(
      LoginUpdateController(authService: Get.find<AuthService>()),
      permanent: false,
    );
  }
}
