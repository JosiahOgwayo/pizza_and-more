import 'package:get/get.dart';

class HomeScreenController extends GetxController {
  var selectedScreenIndex = 0.obs;

  void updateSelectedIndex(int pos) {
    selectedScreenIndex.value = pos;
  }
}
