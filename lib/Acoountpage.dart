import 'package:flutter/material.dart';
class Acoountpage extends StatefulWidget {
  const Acoountpage({super.key});

  @override
  State<Acoountpage> createState() => _AcoountpageState();
}

class _AcoountpageState extends State<Acoountpage> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.account_box,size: 30,color: Colors.grey,),
          SizedBox(height: 20,),
          Text('الحساب',style: TextStyle(fontSize: 24,color: Colors.grey),)
        ],
      ),
    );
  }
}
