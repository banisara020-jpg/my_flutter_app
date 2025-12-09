import 'package:flutter/material.dart';
import 'EveningPage.dart';
import 'MorningPage.dart';
import 'SettingsPage.dart';
import 'SleepPage.dart';
import 'TasbeehPage.dart';
import 'WakePage.dart';


class HomePage extends StatefulWidget {
   HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final List<Widget> pages = [
     TasbeehPage(),
     MorningPage(),
     EveningPage(),
     SleepPage(),
     WakePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("تطبيق الأذكار",),
        backgroundColor: Colors.yellow,
      ),

      // ------------------ Drawer ------------------
      drawer: Drawer(
        child: ListView(
          children: [
             DrawerHeader(
              child: Center(
                child: Text(
                  "القائمة الجانبية",
                  style: TextStyle(fontSize: 22),
                ),
              ),
            ),

            ListTile(
              leading:  Icon(Icons.home),
              title:  Text("الرئيسية"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>  HomePage())
                );
              },
            ),

            ListTile(
              leading:  Icon(Icons.settings),
              title:  Text("الإعدادات"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  SettingsPage()),
                );
              },
            ),
          ],
        ),
      ),

      // ------------------ Body ------------------
      body: pages[currentIndex],

      // ------------------ Bottom Navigation ------------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        unselectedItemColor: Colors.grey[600],
        selectedItemColor: Colors.yellow[800],
        items:  [
          BottomNavigationBarItem(
            icon: Icon(Icons.format_list_numbered),
            label: "التسبيح",
              ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wb_sunny),
            label: "الصباح",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.nights_stay),
            label: "المساء",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bed),
            label: "النوم",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.alarm),
            label: "الاستيقاظ",
          ),
        ],
      ),
    );
  }
}
