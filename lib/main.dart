import 'package:flutter/material.dart';

import 'HomePage.dart';

void main() {
  runApp( MyApp());
}
class  MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق الأذكار',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home:  HomePage(),
    );
  }
}
