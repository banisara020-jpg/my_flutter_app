import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          drawer: Drawer(
            child: ListView(
              children:  [
                DrawerHeader(child: Center(
                  child: Text('القائمة الجانبية'),
                ))
                ,ListTile(
                  leading: Icon(Icons.home),
                  title: Text('الصفحة الرئيسية'),
                  onTap: (){
                    print('on tap page home');
                  },

                ),
                ListTile(
                  leading: Icon(Icons.add_circle),
                  title: Text('إضافة'),
                  onTap: (){
                    print('on tap page home');
                  },
                )
              ],
            ),
          ),
          appBar: AppBar(
              title: Text('this'),
              actions: [
                PopupMenuButton(itemBuilder: (context)=>[
                  PopupMenuItem(child: Text('الاعدادات')
                    ,onTap: (){

                    },
                  ),
                  PopupMenuItem(child: Text('مساعدة')
                    ,onTap: (){

                    },
                  )
                ],
                ),
              ]
          ),
        ));

  }
}
