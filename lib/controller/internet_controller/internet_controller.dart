import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class InternetController extends GetxController {
  RxBool isOneline = false.obs;
  @override
  void onInit() {
    super.onInit();
    interntCheck();
  }

  void interntCheck() async {
    while (true) {
      try {
        final response = await http.get(Uri.parse("https://www.google.com"));
        if (response.statusCode == 200) {
          isOneline.value = true;
          update();
        } else {
          isOneline.value = false;
          update();
        }
      } catch (e) {
        isOneline.value = false;
        update();
      }
      await Future.delayed(Duration(seconds: 5));
    }
  }
}
