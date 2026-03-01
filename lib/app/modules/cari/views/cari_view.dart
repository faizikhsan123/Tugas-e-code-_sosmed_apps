import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cari_controller.dart';

class CariView extends GetView<CariController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        child: AppBar(
          backgroundColor: Colors.grey[200],
          title: Text(
            '// Cari Fess',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CircleAvatar(
                backgroundColor: Colors.blue[100],
                child: Icon(Icons.person, color: Colors.blue),
              ),
            ),
          ],
          centerTitle: true,
          flexibleSpace: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: controller.cariC,
                onSubmitted: (value) {
                  controller.search();
                  controller.cariC.clear();
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: 'Cari kata kunci ...',
                  fillColor: Colors.white,
                  filled: true,
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
          ),
        ),
        preferredSize: Size.fromHeight(140),
      ),
      body: GetBuilder<CariController>(
        builder: (controller) {
          return FutureBuilder(
            future: controller.futurePosts,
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
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor:
                                        Colors.blue[100],
                                    child: Icon(Icons.person,
                                        color: Colors.blue),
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
                           Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.favorite_border_outlined),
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
          );
        },
      ),
    );
  }
}