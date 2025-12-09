import 'package:flutter/material.dart';

class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});

  @override
  State<TasbeehPage> createState() => _TasbeehPageState();
}

class _TasbeehPageState extends State<TasbeehPage> {
  // قائمة الأذكار
  List<Map<String, dynamic>> zekrList = [
    {"text": "سبحان الله", "count": 0},
    {"text": "الحمد لله", "count": 0},
    {"text": "لا إله إلا الله", "count": 0},
    {"text": "الله أكبر", "count": 0},
    {"text": "استغفر الله", "count": 0},
    {"text": "اللهم صل على محمد", "count": 0},
  ];

  // كنترولر لإضافة ذكر جديد
  final TextEditingController zekrController = TextEditingController();

  // إضافة ذكر
  void addZekr(String text) {
    if (text.isEmpty) return;

    setState(() {
      zekrList.add({"text": text, "count": 0});
    });

    zekrController.clear();
  }

  // تصفير العدّاد
  void resetCount(int index) {
    setState(() {
      zekrList[index]["count"] = 0;
    });
  }

  // زيادة التسبيح
  void increaseCount(int index) {
    setState(() {
      zekrList[index]["count"]++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("صفحة التسبيح",style: TextStyle(color: Colors.yellow),),
        actions: [
          PopupMenuButton(
            icon: const Icon(Icons.add),
            itemBuilder: (context) => [
              PopupMenuItem(
                enabled: false,
                child: Column(
                  children: [
                    const Text("إضافة ذكر جديد"),
                    const SizedBox(height: 10),
                    TextField(
                      controller: zekrController,
                      decoration: const InputDecoration(
                        hintText: "اكتب الذكر هنا",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        addZekr(zekrController.text);
                        Navigator.pop(context);
                      },
                      child: const Text("إضافة"),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: zekrList.length,
        itemBuilder: (context, index) {
          final item = zekrList[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(
                item["text"],
                style: const TextStyle(fontSize: 18),
              ),

              subtitle: Text(
                "العدد: ${item["count"]}",
                style: const TextStyle(fontSize: 16),
              ),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // زر تسبيح
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.green),
                    onPressed: () => increaseCount(index),
                  ),

                  // زر تصفير
                  IconButton(
                    icon: const Icon(Icons.refresh, color: Colors.red),
                    onPressed: () => resetCount(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
