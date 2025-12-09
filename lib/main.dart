import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  shared11_preferences(),
    );
  }
}


class shared11_preferences extends StatefulWidget {
  const shared11_preferences({super.key});

  @override
  State<shared11_preferences> createState() => _shared11_preferencesState();
}

class _shared11_preferencesState extends State<shared11_preferences> {
  final _contollre1=TextEditingController();
  final _contollre2=TextEditingController();

  Future<void> _Storgedata() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('Textfild1', _contollre1.text.trim());
    _contollre1.clear();
  }
  Future<void> _getdata() async {
    final prefs = await SharedPreferences.getInstance();
    final Texrfild1 = await prefs.getString('Textfild1');
    _contollre2.text=Texrfild1!;
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('SharedPreferences'),
        backgroundColor: Colors.grey[600],),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: _contollre1,
              decoration: InputDecoration(
                  labelText: 'الحقل الاول'
              ),
            ),
            ElevatedButton(
                onPressed:_Storgedata ,
                child: Text('تخزين')),
            TextField(
              controller: _contollre2,
              decoration: InputDecoration(
                  labelText: 'الحقل الثاني'
              ),
            ),
            ElevatedButton(
                onPressed:_getdata ,
                child: Text('جلب'))
          ],
        ),
      ),
    );
  }
}