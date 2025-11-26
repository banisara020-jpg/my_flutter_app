import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('CS3'),backgroundColor:Colors.pink ,),
        body: Center(
          child: Text('Sara Awed Omer Bani',
            style:
            TextStyle(fontSize: 22 ,
                color: Colors.black,
                fontWeight: FontWeight.bold) ,),
        ),
        backgroundColor: Colors.purpleAccent,
      ),
    );
  }
}
