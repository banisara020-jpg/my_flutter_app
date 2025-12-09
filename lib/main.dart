import 'package:flutter/material.dart';

void main() {
  runApp(const MyInteractiveApp());
}
class MyInteractiveApp extends StatefulWidget {
  const MyInteractiveApp({super.key});

  @override
  _MyInteractiveAppState createState() => _MyInteractiveAppState();

}

class _MyInteractiveAppState extends State<MyInteractiveApp> {
  String message ='welcom to flutter';
  int counter =0 ;

  void updateMessge(){
    setState(() {
      message ='Button Pressed';
      counter++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(appBar: AppBar(title: Text('Interactive UI'),),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(message),
              Text("$counter"),
              SizedBox(height: 20),
              ElevatedButton(onPressed: updateMessge, child: Text('press Me'))
            ],
          ),
        ),),
    );
  }
}

