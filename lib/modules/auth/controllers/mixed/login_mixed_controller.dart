import 'package:get/get.dart';
import 'package:getx_auth_series/data/models/login_request.dart';
import 'package:getx_auth_series/data/services/auth_service.dart' show AuthService, messageFromError;

class LoginMixedController extends GetxController {
  LoginMixedController({AuthService? authService})
      : _authService = authService ?? AuthService();

  final AuthService _authService;

  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;

  String get errorMessage => _errorMessage.value;
  bool get isLoading => _isLoading.value;

  Future<void> login(String email, String password) async {
    try {
      _errorMessage.value = '';
      _isLoading.value = true;
      update();
      final request = LoginRequest(email: email, password: password);
      final response = await _authService.login(request);
      _authService.setUser(response.user);
      Get.offAllNamed('/home');
    } catch (e) {
      _errorMessage.value = messageFromError(e);
      update();
    } finally {
      _isLoading.value = false;
      update();
    }
  }
}
