import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {

  // Simpan like berdasarkan id post
  RxMap<int, int> likeCount = <int, int>{}.obs;
  RxMap<int, bool> isLiked = <int, bool>{}.obs;

  Future getAllPost() async {
    String url = 'https://dummyjson.com/posts';
    var response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      List datapost = data['posts'];

      // inisialisasi awal like = 0
      for (var post in datapost) {
        likeCount[post['id']] = 0;
        isLiked[post['id']] = false;
      }

      return datapost;
    }
  }

  void toggleLike(int id) {
    if (isLiked[id] == true) {
      isLiked[id] = false;
      likeCount[id] = (likeCount[id] ?? 1) - 1;
    } else {
      isLiked[id] = true;
      likeCount[id] = (likeCount[id] ?? 0) + 1;
    }
  }
}