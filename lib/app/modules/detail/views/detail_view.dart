import 'package:flutter/material.dart';

import 'package:get/get.dart';


import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  final dataparam = Get.arguments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        title: Text('//Balasan', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          InkWell(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 60,
              height: 60,
              child: CircleAvatar(
                backgroundColor: Colors.blue[100],
                child: Icon(Icons.person, color: Colors.blue),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: ListView(
          children: [
            FutureBuilder(
              future: controller.getSinglePost(),
              builder: (context, asyncSnapshot) {
                if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                if (!asyncSnapshot.hasData) {
                  return Text("tidak ada data");
                }

                var data = asyncSnapshot.data;

                return Container(
                  width: Get.width,
                  color: Colors.grey[200],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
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
                                  'Anonim',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            Text('2 Januari'),
                          ],
                        ),
                        SizedBox(height: 20),
                        Text("${data['body']}"),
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
                );
              },
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Balasan E-Coder",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Expanded(
                child: FutureBuilder(
                  future: controller.getReplyPost(),
                  builder: (context, asyncSnapshot) {
                    if (asyncSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (!asyncSnapshot.hasData) {
                      return Text("tidak ada data");
                    }
                    List data = asyncSnapshot.data;

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: data.length,
                      itemBuilder: (context, index) => Card(
                        elevation: 4,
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
                                          "${data[index]['user']['username']}",
                                        ),
                                      ],
                                    ),
                                    Text("2 Jan"),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Text("${data[index]['body']}"),
                                SizedBox(height: 20),
                                Row(
                                  children: [
                                    Icon(Icons.favorite_outline),
                                    SizedBox(width: 10),
                                    Text("5 Suka"),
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
            ),
            SizedBox(height: 10),
            Container(
              alignment: AlignmentDirectional.bottomCenter,
              width: Get.width,
              color: Colors.grey[200],
              height: 70,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 20),
                    suffixIcon: Icon(Icons.send),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: "Tulis Balasan ...",
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
