import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class TambahController extends GetxController {
  final fessC = TextEditingController();
  final dataParam = Get.arguments;

  Future<dynamic> addPost() async {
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
      String url = 'https://dummyjson.com/posts/add';
      var response = await http.post(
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
