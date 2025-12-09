import 'package:flutter/material.dart';

class EveningPage extends StatefulWidget {
   EveningPage({super.key});

  @override
  State<EveningPage> createState() => _EveningPageState();
}

class _EveningPageState extends State<EveningPage> {
  // قائمة أذكار المساء
  final List<Map<String, dynamic>> eveningAzkar = [
    {
      "text":
      "أمسينا وأمسى الملك لله والحمد لله، لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير.",
      "count": 1
    },
    {
      "text":
      "اللهم بك أمسينا وبك أصبحنا وبك نحيا وبك نموت وإليك المصير.",
      "count": 1
    },
    {
      "text":
      "رضيت بالله رباً، وبالإسلام ديناً، وبمحمد صلى الله عليه وسلم نبياً.",
      "count": 3
    },
    {
      "text":
      "سبحان الله وبحمده.",
      "count": 100
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("أذكار المساء",style: TextStyle(color: Colors.yellow),),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding:  EdgeInsets.all(16),
        itemCount: eveningAzkar.length,
        itemBuilder: (context, index) {
          final zekr = eveningAzkar[index];

          return _buildZekrCard(
            zekr["text"],
            zekr["count"],
            index,
          );
        },
      ),
    );
  }

  // -------------------------------------------------
  //              كارت الذكر (Widget)
  // -------------------------------------------------
  Widget _buildZekrCard(String text, int count, int index) {
    return Card(
      elevation: 3,
      margin:  EdgeInsets.only(bottom: 20),
      child: Padding(
        padding:  EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style:  TextStyle(fontSize: 18, height: 1.6),
              textAlign: TextAlign.right,
            ),

            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "العدد: $count",
                  style:  TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                  ),
                  onPressed: () {
                    setState(() {
                      if (eveningAzkar[index]["count"] > 0) {
                        eveningAzkar[index]["count"]--;
                      }
                    });
                  },
                  child:  Text("تسبيح"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
