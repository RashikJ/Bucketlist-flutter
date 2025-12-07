import 'package:bucketlist/add_screen.dart';
import 'package:bucketlist/view_screen.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<dynamic> BucketListData = [];
  bool isLoading = false;
  bool isError = false;

  Future<void> GetData() async {
    try {
      setState(() {
        isLoading = true;
      });
      Response response = await Dio().get(
        'https://bucketlist-1d3a7-default-rtdb.firebaseio.com/bucketlist.json',
      );
      setState(() {
        if (response.data is List) {
          BucketListData = response.data;
        } else {
          BucketListData = [];
        }
        isLoading = false;
        isError = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        isError = true;
      });
      print(e);
    }
  }

  @override
  void initState() {
    GetData();
    super.initState();
  }

  Widget Showerror() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.warning),
          Text('Something is wrong'),
          ElevatedButton(onPressed: GetData, child: Text('Try again')),
        ],
      ),
    );
  }

  Widget ListWidget() {
    List<dynamic> filterData =
        BucketListData.where(
          (element) => !((element?["completed"]) ?? false),
        ).toList();
    return filterData.length < 1
        ? Center(child: Text("The list is empty"))
        : ListView.builder(
          itemCount: BucketListData.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child:
                  ((BucketListData[index] is Map) &&
                          !(BucketListData[index]?['completed'] ?? false))
                      ? ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return ViewScreen(
                                  index: index,
                                  item: BucketListData[index]['item'] ?? "",
                                  image: BucketListData[index]['Image'] ?? "",
                                );
                              },
                            ),
                          ).then((value) {
                            if (value == "refresh") {
                              GetData();
                            }
                          });
                        },
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(
                            BucketListData[index]?['Image'] ?? " ",
                          ),
                        ),
                        title: Text(BucketListData[index]?['item'] ?? ""),
                        trailing: Text(
                          BucketListData[index]?['Cost'].toString() ?? "",
                        ),
                      )
                      : SizedBox(),
            );
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return AddScreen(newIndex: BucketListData.length);
              },
            ),
          ).then((value) {
            if (value == "refresh") {
              GetData();
            }
          });
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        centerTitle: true,
        title: Text('BuckList'),
        actions: [
          Padding(
            padding: EdgeInsets.all(8),
            child: InkWell(onTap: GetData, child: Icon(Icons.refresh)),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          GetData();
        },
        child:
            isLoading
                ? Center(child: CircularProgressIndicator())
                : isError
                ? Showerror()
                : BucketListData.isEmpty
                ? Center(child: Text("The List is Empty"))
                : ListWidget(),
      ),
    );
  }
}
