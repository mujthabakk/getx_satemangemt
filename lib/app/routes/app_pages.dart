import 'package:get/get.dart';
import 'package:getx_auth_series/app/bindings/login_mixed_binding.dart';
import 'package:getx_auth_series/app/bindings/login_obs_binding.dart';
import 'package:getx_auth_series/app/bindings/login_update_binding.dart';
import 'package:getx_auth_series/app/bindings/signup_mixed_binding.dart';
import 'package:getx_auth_series/app/bindings/signup_obs_binding.dart';
import 'package:getx_auth_series/app/bindings/signup_update_binding.dart';
import 'package:getx_auth_series/app/routes/app_routes.dart';
import 'package:getx_auth_series/modules/auth/views/demo_menu_page.dart';
import 'package:getx_auth_series/modules/auth/views/home_page.dart';
import 'package:getx_auth_series/modules/auth/views/login_getbuilder_page.dart';
import 'package:getx_auth_series/modules/auth/views/login_getview_page.dart';
import 'package:getx_auth_series/modules/auth/views/login_getwidget_page.dart';
import 'package:getx_auth_series/modules/auth/views/login_getx_page.dart';
import 'package:getx_auth_series/modules/auth/views/login_mixed_page.dart';
import 'package:getx_auth_series/modules/auth/views/login_obx_page.dart';
import 'package:getx_auth_series/modules/auth/views/signup_getbuilder_page.dart';
import 'package:getx_auth_series/modules/auth/views/signup_getview_page.dart';
import 'package:getx_auth_series/modules/auth/views/signup_getwidget_page.dart';
import 'package:getx_auth_series/modules/auth/views/signup_getx_page.dart';
import 'package:getx_auth_series/modules/auth/views/signup_mixed_page.dart';
import 'package:getx_auth_series/modules/auth/views/signup_obx_page.dart';

class AppPages {
  AppPages._();

  static const String initial = AppRoutes.menu;

  static final List<GetPage<dynamic>> routes = <GetPage<dynamic>>[
    GetPage(name: AppRoutes.menu, page: () => const DemoMenuPage()),
    GetPage(name: AppRoutes.home, page: () => const HomePage()),

    GetPage(name: AppRoutes.loginGetView, page: () => const LoginGetViewPage(), binding: LoginObsBinding()),
    GetPage(name: AppRoutes.loginGetBuilder, page: () => const LoginGetBuilderPage(), binding: LoginUpdateBinding()),
    GetPage(name: AppRoutes.loginObx, page: () => const LoginObxPage(), binding: LoginObsBinding()),
    GetPage(name: AppRoutes.loginGetX, page: () => const LoginGetXPage(), binding: LoginObsBinding()),
    GetPage(name: AppRoutes.loginGetWidget, page: () => const LoginGetWidgetPage(), binding: LoginObsBinding()),
    GetPage(name: AppRoutes.loginMixed, page: () => const LoginMixedPage(), binding: LoginMixedBinding()),

    GetPage(name: AppRoutes.signupGetView, page: () => const SignupGetViewPage(), binding: SignupObsBinding()),
    GetPage(name: AppRoutes.signupGetBuilder, page: () => const SignupGetBuilderPage(), binding: SignupUpdateBinding()),
    GetPage(name: AppRoutes.signupObx, page: () => const SignupObxPage(), binding: SignupObsBinding()),
    GetPage(name: AppRoutes.signupGetX, page: () => const SignupGetXPage(), binding: SignupObsBinding()),
    GetPage(name: AppRoutes.signupGetWidget, page: () => const SignupGetWidgetPage(), binding: SignupObsBinding()),
    GetPage(name: AppRoutes.signupMixed, page: () => const SignupMixedPage(), binding: SignupMixedBinding()),
  ];
}
