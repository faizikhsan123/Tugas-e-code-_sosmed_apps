import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class DetailController extends GetxController {
  final data = Get.arguments;
  final idPost = Get.arguments['id'];

  Future getSinglePost() async {
    String url = 'https://dummyjson.com/posts/$idPost';
    var response = await http.get(Uri.parse(url));
    var data = jsonDecode(response.body);
    return data;
  }

  Future getReplyPost() async {
    String url = 'https://dummyjson.com/posts/${idPost}/comments';
    var response = await http.get(Uri.parse(url));

    var data = jsonDecode(response.body);

    List datapost = data['comments'];

    return datapost;
  }
}
