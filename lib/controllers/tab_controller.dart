
import 'package:get/get.dart';

class TabOneController extends GetxController {
  /// 0 = Today, 1 = Weekly, 2 = Monthly
  final selectedTabOne = 2.obs;

  void changeTab(int index) {
    selectedTabOne.value = index;
  }
}

class TabTwoController extends GetxController {
  /// 0 = Today, 1 = Weekly, 2 = Monthly
  final selectedTabTwo = 1.obs;

  void changeTab(int index) {
    selectedTabTwo.value = index;
  }
}
