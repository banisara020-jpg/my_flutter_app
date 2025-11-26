import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Textfild2() ,
    );
  }
}
class Textfild2 extends StatefulWidget {
  Textfild2({super.key});

  @override
  State<Textfild2> createState() => _Textfild2State();
}

class _Textfild2State extends State<Textfild2> {
  TextEditingController _controller1= TextEditingController();
  TextEditingController _controller2= TextEditingController();
  late String controller3;
  void _login(){
    setState(() {
      _controller2.text=_controller1.text;
    });
  }
  void _Navgitor(){

    Navigator.push(
        context,
        MaterialPageRoute(builder: (context)=>Towpage(
            name: _controller1.text

        )));
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('Home Page'),
        backgroundColor: Colors.pinkAccent,

      ),
      body: Column(
          children: [
            SizedBox(height: 20,),
            TextField(
              decoration: InputDecoration(
                  labelText: 'Enter the Name',
                  hintText:'sara' ,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0)
                  )
              ),
              controller: _controller1,
            ),
            SizedBox(height: 20,),
            TextField(
              decoration: InputDecoration(
                  labelText: ' the Name',
                  //  hintText:'ahmed' ,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0)
                  )
              ),
              controller: _controller2,
              readOnly: true,
            ),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                ),
                onPressed: (){

                  _login();
                },

                child: Text('Submit',style: TextStyle(color: Colors.white),)),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                ),
                onPressed: (){
                  _Navgitor();
                },
                child: Text('Navgitor',style: TextStyle(color: Colors.white),)),
          ]
      ),
    );
  }
}
class Towpage extends StatelessWidget {
  final String name;
  Towpage({super.key,
    required this.name
  });

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('Tow Page'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Center(
        child: Text(name),
      ),
    );
  }
}