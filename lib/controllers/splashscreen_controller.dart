import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_31/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    
    await Future.delayed(const Duration(seconds: 5));

    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString("token");

    if (savedToken != null && savedToken.isNotEmpty) {
      Get.offAllNamed(AppRoutes.home);
    }
  
    else {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
