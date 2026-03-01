import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:tes_ecode/app/routes/app_pages.dart';

class LoginController extends GetxController {
  final userC = TextEditingController();
  final passC = TextEditingController();

  RxBool ishide = false.obs;

  Future<void> login() async {
    if (userC.text.isEmpty || passC.text.isEmpty) {
      Get.snackbar("Error", "Username dan Password tidak boleh kosong");
      return;
    }

    final urlLogin = Uri.parse("https://dummyjson.com/auth/login");

    final response = await http.post(
      urlLogin,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"username": "emilys", "password": "emilyspass"}),
    );

    if (response.statusCode == 200) {
      if (userC.text == 'emilys' && passC.text == 'emilyspass') {
        final data = jsonDecode(response.body);
        print(data);
        Get.offAllNamed(Routes.HOME, arguments: data);
      }else {
        Get.snackbar("Error", "Username atau Password salah");
      }
    } else {
      print("Login gagal");
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    userC.text = "emilys";
    passC.text = "emilyspass";
    super.onInit();
  }
}
