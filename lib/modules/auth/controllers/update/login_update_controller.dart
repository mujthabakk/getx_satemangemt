import 'package:get/get.dart';
import 'package:getx_auth_series/data/models/login_request.dart';
import 'package:getx_auth_series/data/services/auth_service.dart' show AuthService, messageFromError;

class LoginUpdateController extends GetxController {
  LoginUpdateController({AuthService? authService})
      : _authService = authService ?? AuthService();

  final AuthService _authService;

  bool _isLoading = false;
  String _errorMessage = '';

  String get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  Future<void> login(String email, String password) async {
    try {
      _errorMessage = '';
      _isLoading = true;
      update();
      final request = LoginRequest(email: email, password: password);
      final response = await _authService.login(request);
      _authService.setUser(response.user);
      Get.offAllNamed('/home');
    } catch (e) {
      _errorMessage = messageFromError(e);
      update();
    } finally {
      _isLoading = false;
      update();
    }
  }
}
