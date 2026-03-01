import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;


class ProfileController extends GetxController {
  final dataParam = Get.arguments;

  Future getPostById() async {
    String url = 'https://dummyjson.com/posts/user/${dataParam['id']}';
    var response = await http.get(Uri.parse(url));
    var data = jsonDecode(response.body);

    final dataPost = data['posts'];
    return dataPost;
  }

  Future deleteById() async {
    String url = 'https://dummyjson.com/users/${dataParam['id']}';
    var response = await http.delete(Uri.parse(url));
    var data = jsonDecode(response.body);

    print("data : $data");
    return data;
  }

  Future deletePostById() async {
    String url = 'https://dummyjson.com/posts/${dataParam['id']}';
    var response = await http.delete(Uri.parse(url));
    var data = jsonDecode(response.body);

    print("data postssssss : $data");
    return data;
  }

  

  


}
