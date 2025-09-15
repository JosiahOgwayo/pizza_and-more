
import 'package:get/get_navigation/src/routes/get_route.dart';
// ignore: unused_import
import 'package:pizza_and_more/main.dart';
import 'package:pizza_and_more/view/widgets/screens/homescreen.dart';
import 'package:pizza_and_more/view/widgets/screens/login.dart';
import 'package:pizza_and_more/view/widgets/screens/signup.dart';

final List<GetPage> routes=[
GetPage(name: "/", page: ()=>LoginPage()),
GetPage(name: "/RegistrationPage", page: ()=>RegistrationPage()),
GetPage(name: "/Homescreen", page: ()=>HomeScreen()),
];