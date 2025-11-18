import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as https ;
import 'package:pas_mobile_11pplg1_31/helpers/client_network.dart';
import 'package:pas_mobile_11pplg1_31/models/login_mobile.dart';
import 'package:pas_mobile_11pplg1_31/models/register_mobile.dart';
import 'package:pas_mobile_11pplg1_31/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final username = TextEditingController();
  final password = TextEditingController();
  final full_name = TextEditingController();
  final email = TextEditingController();

  var isLoading = false.obs;
  var loginStatus = "".obs;
  var registerStatus = "".obs;


  Future<void> login() async {
    final user = username.text.trim();
    final pass = password.text.trim();

    if (user.isEmpty || pass.isEmpty) {
      Get.snackbar("Error", "Username dan password tidak boleh kosong");
      return;
    }

    isLoading.value = true;
    loginStatus.value = "";

    try {
      final url = Uri.parse("${ClientNetwork.baseUrl}latihan/login");
      final response = await https.post(
        url,
        body: {'username': user, 'password': pass},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final loginModel = LoginModel.fromJson(data);

        if (loginModel.status == true) {
          final token = loginModel.token ?? data['token'];
          if (token != null && token.isNotEmpty) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString("token", token);

            loginStatus.value = "Login berhasil: ${loginModel.message}";
            Get.snackbar("Sukses", loginModel.message);

            // Jangan hapus controller langsung setelah login
            // Biar tidak terjadi error dispose
            Get.offAllNamed(AppRoutes.home);
          } else {
            Get.snackbar("Error", "Token tidak ditemukan di response");
          }
        } else {
          loginStatus.value = "Login gagal: ${loginModel.message}";
          Get.snackbar("Gagal", loginModel.message);
        }
      } else {
        loginStatus.value = "Error: ${response.statusCode}";
        Get.snackbar("Error", "Kode HTTP: ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    final user = username.text.trim();
    final pass = password.text.trim();
    final name = full_name.text.trim();
    final mail = email.text.trim();

    if (user.isEmpty || pass.isEmpty) {
      Get.snackbar("Error", "Username, password, Nama Dan Email tidak boleh kosong");
      return;
    }

    isLoading.value = true;
    loginStatus.value = "";

    try {
      final url = Uri.parse("${ClientNetwork.baseUrl}latihan/register");
      final response = await https.post(
        url,
        body: {'username': user, 'password': pass, 'full_name': name, 'email': mail},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final registerModel = RegisterModel.fromJson(data);

        if (registerModel.status == true) {

            registerStatus.value = "Berhasil Membuat: ${registerModel.message}";
            Get.snackbar("Sukses", registerModel.message);

            // Jangan hapus controller langsung setelah login
            // Biar tidak terjadi error dispose
            Get.offAllNamed(AppRoutes.home);
          } else {
            Get.snackbar("Error", "Token tidak ditemukan di response");
          }
      }
     } catch (e) {
      Get.snackbar("Error", e.toString());
     } finally {
      isLoading.value = false;
     }

  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.snackbar("Logout", "Anda telah keluar dari akun");
    Get.offAllNamed(AppRoutes.login);
  }


}