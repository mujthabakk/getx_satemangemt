import 'package:get/get.dart';
import 'package:getx_auth_series/data/models/auth_response.dart';
import 'package:getx_auth_series/data/models/signup_request.dart';
import 'package:getx_auth_series/data/services/auth_service.dart' show AuthService, messageFromError;

class SignupMixedController extends GetxController {
  SignupMixedController({AuthService? authService})
      : _authService = authService ?? AuthService();

  final AuthService _authService;

  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;

  String get errorMessage => _errorMessage.value;
  bool get isLoading => _isLoading.value;

  Future<void> signup({
    required String email,
    required String password,
    required String name,
    required int age,
    required String location,
  }) async {
    try {
      _errorMessage.value = '';
      _isLoading.value = true;
      update();
      final request = SignupRequest(
        email: email,
        password: password,
        name: name,
        age: age,
        location: location,
      );
      final AuthResponse response = await _authService.signup(request);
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
