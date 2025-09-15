import 'package:get/get.dart';
import '../view/widgets/screens/login.dart';
import '../view/widgets/screens/signup.dart';
import '../view/widgets/screens/homescreen.dart';
import '../controller/login_controller.dart';
import '../controller/signup_controller.dart';

class AppRoutes {
  static const String login = '/';
  static const String signup = '/RegistrationPage';
  static const String home = '/Homescreen';

  static final routes = [
    GetPage(
      name: login,
      page: () => LoginPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LoginController>(() => LoginController());
      }),
    ),
    GetPage(
      name: signup,
      page: () => RegistrationPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SignUpController>(() => SignUpController());
      }),
    ),
    GetPage(
      name: home,
      page: () => HomeScreen(),
    ),
  ];
} 