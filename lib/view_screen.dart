import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ViewScreen extends StatefulWidget {
  final String item;
  final String image;
  final int index;
  ViewScreen({
    super.key,
    required this.item,
    required this.image,
    required this.index,
  });

  @override
  State<ViewScreen> createState() => _ViewScreenState();
}

class _ViewScreenState extends State<ViewScreen> {
  Future<void> DeleteData() async {
    Navigator.pop(context);
    try {
      Response response = await Dio().delete(
        'https://bucketlist-1d3a7-default-rtdb.firebaseio.com/bucketlist/${widget.index}.json',
      );
      Navigator.pop(context, "refresh");
    } catch (e) {
      print(e);
    }
  }

  Future<void> ChangeData() async {
    try {
      Map<String, dynamic> data = {"completed": true};
      Response response = await Dio().patch(
        'https://bucketlist-1d3a7-default-rtdb.firebaseio.com/bucketlist/${widget.index}.json',
        data: data,
      );
      Navigator.pop(context, "refresh");
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item),
        centerTitle: true,
        actions: [
          PopupMenuButton(
            onSelected: (value) {
              if (value == 1) {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text("Are you sure want to delete?"),
                      actions: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text('cancel'),
                        ),
                        InkWell(onTap: DeleteData, child: Text('confirm')),
                      ],
                    );
                  },
                );
              }
              if (value == 2) {
                ChangeData();
              }
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem(value: 1, child: Text('Delete')),
                PopupMenuItem(value: 2, child: Text('Mark as complete')),
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(widget.image),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
