import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class CariController extends GetxController {
  final cariC = TextEditingController();

  Future? futurePosts;

  Future cariPost(String text) async {
    String url;

    if (text.isEmpty) {
      url = 'https://dummyjson.com/posts';
    } else {
      url = 'https://dummyjson.com/posts/search?q=$text';
    }

    var response = await http.get(Uri.parse(url));
    var data = jsonDecode(response.body);

    List datapost = data['posts'];
    return datapost;
  }

  void search() {
    futurePosts = cariPost(cariC.text);
    update();
  }

  @override
  void onInit() {
    super.onInit();
    futurePosts = cariPost(""); // pertama kali tampil semua
  }
}