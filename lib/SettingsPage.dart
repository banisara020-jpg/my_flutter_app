import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
   SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool soundEnabled = true;
  double fontSize = 18;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("الإعدادات"),
        centerTitle: true,
      ),

      body: ListView(
        padding:  EdgeInsets.all(16),
        children: [
          // ---------------------------
          //       الوضع الليلي
          // ---------------------------
          SwitchListTile(
            title:  Text(
              "الوضع الليلي",
              style: TextStyle(fontSize: 20),
            ),
            value: darkMode,
            onChanged: (value) {
              setState(() {
                darkMode = value;
              });
            },
            secondary:  Icon(Icons.dark_mode),
          ),

           SizedBox(height: 10),

          // ---------------------------
          //       أصوات التطبيق
          // ---------------------------
          CheckboxListTile(
            title:  Text(
              "تفعيل الأصوات",
              style: TextStyle(fontSize: 20),
            ),
            value: soundEnabled,
            onChanged: (value) {
              setState(() {
                soundEnabled = value ?? true;
              });
            },
            secondary:  Icon(Icons.volume_up),
          ),

           SizedBox(height: 20),

          // ---------------------------
          //       حجم الخط
          // ---------------------------
           Text(
            "حجم الخط",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),

          Slider(
            value: fontSize,
            min: 14,
            max: 30,
            divisions: 8,
            label: fontSize.toStringAsFixed(0),
            onChanged: (value) {
              setState(() {
                fontSize = value;
              });
            },
          ),

           SizedBox(height: 20),

          // معاينة حجم الخط
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[200],
            ),
            child: Text(
              "هذا مثال على حجم الخط",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
