import 'package:flutter/material.dart';

class MorningPage extends StatefulWidget {
   MorningPage({super.key});

  @override
  State<MorningPage> createState() => _MorningPageState();
}

class _MorningPageState extends State<MorningPage> {
  // قائمة أذكار الصباح
  final List<Map<String, dynamic>> morningAzkar = [
    {
      "text":
      "أصبحنا وأصبح الملك لله، والحمد لله، لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير.",
      "count": 1
    },
    {
      "text":
      "اللهم بك أصبحنا وبك أمسينا وبك نحيا وبك نموت وإليك المصير.",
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
    {
      "text":
      "اللهم اني أصبحت أشهدك و أشهد حمله عرشك وملائكتك و جيع خقك انك أنت الله لا إله إلا أنت وحدك لا شريك لك و أن محمد عبدك و رسولك.",
      "count": 4
    },
    {
      "text":
      "استغفر الله.",
      "count": 100
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("أذكار الصباح",style: TextStyle(color: Colors.yellow),),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding:  EdgeInsets.all(16),
        itemCount: morningAzkar.length,
        itemBuilder: (context, index) {
          final zekr = morningAzkar[index];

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
  //              كـارت الذكر (Widget)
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
              style: TextStyle(fontSize: 18, height: 1.6),
              textAlign: TextAlign.right,

            ),

             SizedBox(height: 14),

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
                      if (morningAzkar[index]["count"] > 0) {
                        morningAzkar[index]["count"]--;
                      }
                    });
                  },
                  child:  Text("تسبيح",),
                ),
              ],
            )
          ],
        ),
      ),
    );

  }
}
