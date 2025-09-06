import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  ListViewPage({super.key});

  final List<String>arr = ['Jhon', 'Bob', 'Alice', 'Rocky'];
  final List<int> clrCode = [500, 600, 700, 800];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List View Page'),),
      body: Center(
        child: ListView.builder(
          itemCount: arr.length,
          itemBuilder: (BuildContext context,  int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              child: Container(
                alignment: Alignment.centerLeft,
                height: 50,
                color: Colors.blue[clrCode[index]],
                child: Center(
                  child: Text('Name: ${arr[index]}', style: TextStyle(color: Colors.white),),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

