import 'package:flutter/material.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home,size: 30,color: Colors.grey,),
          SizedBox(height: 20,),
          Text('الرئيسية',style: TextStyle(fontSize: 24,color: Colors.grey),)
        ],
      ),
    );
  }
}
