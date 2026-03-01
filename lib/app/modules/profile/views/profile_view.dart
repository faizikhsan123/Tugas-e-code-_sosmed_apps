import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:tes_ecode/app/routes/app_pages.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  final dataParam = Get.arguments;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: Get.width,
              child: Image.asset("assets/images/banner.png"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 50,
                  height: 50,

                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.arrow_back_ios, color: Colors.black),
                  ),
                ),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 253, 176, 176),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    onPressed: () async {
                      await controller.deleteById();
                      Get.offAllNamed(Routes.LOGIN);
                    },
                    icon: Icon(
                      Icons.logout_outlined,
                      color: const Color.fromARGB(255, 255, 56, 56),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 180, horizontal: 0),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      width: 100,
                      height: 100,
                      child: Image.network(
                        "${dataParam['image']}",
                        fit: BoxFit.cover,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        border: Border.all(width: 4, color: Colors.white),

                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        Text(
                          "${dataParam['username']}",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("@${dataParam['username']}"),
                      ],
                    ),
                  ),
                ),
                Divider(),
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Fess yang kamu buat",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Divider(),
                Expanded(
                  child: FutureBuilder(
                    future: controller.getPostById(),
                    builder: (context, asyncSnapshot) {
                      if (asyncSnapshot.connectionState ==
                          ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }

                      if (!asyncSnapshot.hasData) {
                        return Center(child: Text("Tidak ada data"));
                      }
                      List data = asyncSnapshot.data;

                      return ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (context, index) => Card(
                          child: Container(
                            width: Get.width,
                            color: Colors.grey[200],
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: Colors.blue[100],
                                            child: Icon(
                                              Icons.person,
                                              color: Colors.blue,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            "${dataParam['username']}",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            "Saya",
                                            style: TextStyle(fontSize: 16),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Text("2 Januari "),
                                          IconButton(
                                            onPressed: () {
                                              Get.bottomSheet(
                                                Container(
                                                  padding: EdgeInsets.all(20),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.vertical(
                                                          top: Radius.circular(
                                                            20,
                                                          ),
                                                        ),
                                                  ),
                                                  child: Wrap(
                                                    children: [
                                                      ListTile(
                                                        leading: Icon(
                                                          Icons.edit,
                                                          color: Colors.blue,
                                                        ),
                                                        title: Text("Edit"),
                                                        onTap: () {
                                                          Get.back();
                                                          Get.toNamed(
                                                            Routes.EDIT,
                                                            arguments:
                                                                data[index],
                                                          );
                                                        },
                                                      ),
                                                      ListTile(
                                                        leading: Icon(
                                                          Icons.delete,
                                                          color: Colors.red,
                                                        ),
                                                        title: Text("Delete"),
                                                        onTap: () async {
                                                          Get.defaultDialog(
                                                            title: "Delete",
                                                            middleText:
                                                                "Apakah kamu yakin ingin menghapus fess ini?",
                                                            backgroundColor:
                                                                Colors.white,
                                                            radius: 10,

                                                            confirm: ElevatedButton(
                                                              style: ElevatedButton.styleFrom(
                                                                backgroundColor:
                                                                    Colors.red,
                                                              ),
                                                              child: Text(
                                                                "Hapus",
                                                                style: TextStyle(
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                              onPressed: () async {
                                                                await controller
                                                                    .deletePostById();
                                                                Get.back();
                                                                Get.back();
                                                              },
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                            icon: Icon(Icons.more_horiz),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  Text("${data[index]['title']}"),
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {},
                                        icon: Icon(
                                          Icons.favorite_border_outlined,
                                        ),
                                      ),
                                      Text("0"),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
