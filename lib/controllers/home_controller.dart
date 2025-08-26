import 'package:get/get.dart';

class HomeController extends GetxController {
  RxBool isLoading = true.obs;
  RxList<String> homeData = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  void fetchHomeData() async {
    await Future.delayed(const Duration(seconds: 1)); // mock delay
    homeData.assignAll(['Hotel A', 'Hotel B', 'Hotel C']);
    isLoading.value = false;
  }
}
