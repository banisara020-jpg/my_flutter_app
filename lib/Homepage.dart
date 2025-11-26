import 'package:flutter/material.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  TextEditingController _controller1= TextEditingController();
  TextEditingController _controller2= TextEditingController();
  late String controller3;
  void _login(){
    setState(() {
      _controller2.text=_controller1.text;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  backgroundColor: Colors.teal,
                ),
                onPressed: (){

                  _login();
                },

                child: Text('Submit',style: TextStyle(color: Colors.white),)),

          ]
      ),

    );
  }
}
