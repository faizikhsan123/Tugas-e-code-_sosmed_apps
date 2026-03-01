import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditController extends GetxController {
  TextEditingController fessC = TextEditingController();
  final dataParam = Get.arguments;

  Future<dynamic> editPost() async {
    if (fessC.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Postingan tidak boleh kosong",
        backgroundColor: Colors.amber,
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    }

    try {
      String url = 'https://dummyjson.com/posts/${dataParam['id']}';
      var response = await http.put(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "userId": dataParam['id'],
          "title": fessC.text.trim(),
        }),
      );

      var data = jsonDecode(response.body);
      print(data);

      return data;
    } catch (e) {
      Get.snackbar(
        "Error",
        "Postingan gagal ditambahkan",
        backgroundColor: Colors.red,
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    }
  }
}
