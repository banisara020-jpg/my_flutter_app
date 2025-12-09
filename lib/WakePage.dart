import 'package:flutter/material.dart';

class WakePage extends StatelessWidget {
   WakePage({super.key}) ;

  @override
  Widget build(BuildContext context) {
    final azkar = [
      "الحمد لله الذي أحيانا بعد ما أماتناوإليه النشور",
      "لا إله إلا الله وحده لا شريك له ,له الملك وله الحمد وهو على كل شيء قدير",
      "سبحان الله و الحمد لله و لا إله إلا الله و الله أكبر و لا حولا ولا قوة إلا بالله العلي العظيم رب اغفر لي"
    ];

    return Scaffold(
      appBar: AppBar(title:  Text("أذكار الاستيقاظ",style: TextStyle(color: Colors.yellow))),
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
