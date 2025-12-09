import 'package:flutter/material.dart';

class SleepPage extends StatelessWidget {
   SleepPage({super.key});

  @override
  Widget build(BuildContext context) {
    final azkar = [
      " باسمك ربي وضعت جنبي و بك أرفعه فإن أمسكت نفسي فارحمها و إن أرسلتها فاحفظها كما تحفظ به عبادك الصالحين",
      "اللهم قني عذابك يوم تبعث عبادك",
      "باسمك اللهم أموت و أحيا"
    ];

    return Scaffold(
      appBar: AppBar(title:  Text("أذكار النوم",style: TextStyle(color: Colors.yellow))),
      body: ListView.builder(
        itemCount: azkar.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(title: Text(azkar[index])),
          );
        },
      ),
    );
  }
}
