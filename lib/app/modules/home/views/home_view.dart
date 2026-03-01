import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:tes_ecode/app/routes/app_pages.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  final dataParam = Get.arguments;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Image.asset("assets/images/logo.png"),
        title: Text(
          '// E-Code Fess',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(Routes.CARI);
            },
            icon: Icon(Icons.search, size: 35),
          ),
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () => Get.toNamed(Routes.PROFILE, arguments: dataParam),
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.network("${dataParam['image']}", fit: BoxFit.cover),
            ),
          ),
        ],
      ),
      body: FutureBuilder(
        future: controller.getAllPost(),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!asyncSnapshot.hasData) {
            return Center(child: Text("Tidak ada data"));
          }

          List data = asyncSnapshot.data;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) => Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => Get.toNamed(Routes.DETAIL, arguments: data[index]),
                child: Container(
                  width: Get.width,
                  color: Colors.grey[200],
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: Colors.blue[100],
                                  child: Icon(Icons.person, color: Colors.blue),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Anonim",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Text("2 Januari "),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text("${data[index]['body']}"),
                        Obx(
                          () => Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  controller.toggleLike(data[index]['id']);
                                },
                                icon:
                                    controller.isLiked[data[index]['id']] ==
                                        true
                                    ? Icon(Icons.favorite, color: Colors.red)
                                    : Icon(Icons.favorite_border_outlined),
                              ),
                              Text(
                                "${controller.likeCount[data[index]['id']] ?? 0}",
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () {
          Get.toNamed(Routes.TAMBAH, arguments: dataParam);
        },
        child: Icon(Icons.add_comment_outlined, color: Colors.white),
      ),
    );
  }
}
