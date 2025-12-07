import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class AddScreen extends StatefulWidget {
  final int newIndex;
  AddScreen({super.key, required this.newIndex});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  TextEditingController itemText = TextEditingController();
  TextEditingController costText = TextEditingController();
  TextEditingController imageurlText = TextEditingController();

  Future<void> insertData() async {
    Map<String, dynamic> newData = {
      "item": itemText.text,
      "Cost": costText.text,
      "Image": imageurlText.text,
      "completed": false,
    };

    try {
      Response response = await Dio().patch(
        'https://bucketlist-1d3a7-default-rtdb.firebaseio.com/bucketlist/${widget.newIndex}.json',
        data: newData,
      );
      Navigator.pop(context, "refresh");
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    var addForm = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Add BucketList')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: addForm,
          child: Column(
            children: [
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "The item cannot be empty";
                  }
                },
                controller: itemText,
                decoration: InputDecoration(label: Text('Item')),
              ),
              SizedBox(height: 10),

              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "The item cannot be empty";
                  }
                },
                controller: costText,
                decoration: InputDecoration(label: Text('Cost')),
              ),
              SizedBox(height: 10),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "The item cannot be empty";
                  }
                },
                controller: imageurlText,
                decoration: InputDecoration(label: Text('ImageUrl')),
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (addForm.currentState!.validate()) {
                          insertData();
                        }
                      },
                      child: Text('Add Data'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
