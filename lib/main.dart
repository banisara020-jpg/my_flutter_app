import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class  MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return   MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            title: Text('CV',style: TextStyle(color: Colors.white),),
            backgroundColor: Colors.black,
          ),
          body:SingleChildScrollView(
            child:             Column(
              children: [
                Container(
                  width: double.infinity,
                  color: Colors.amber,
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: Image.asset('imege/m.PNG').image,

                      ),
                      Divider(),
                      Text('sara'),
                      Divider(),
                      Text('cs'),
                    ],

                  ),
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Email'),
                    Text('sara@gmail.com')
                  ],

                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('phone'),
                    Text('775836521')
                  ],
                ),
                Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.amber,
                  child: Column(
                    children: [
                      Text('skils'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text('1- Quick learning and adaptability to the work environment'),
                              Text('2- Creativity and innovation'),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.amber,
                  child: Column(
                    children: [
                      Text('Academic Qualifications'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text('1- High School Certificate'),
                              Text('2- Training Certificate'),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.amber,
                  child: Column(
                    children: [
                      Text('Practical Qualifications'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text('1- Experience in using computers'),
                              Text('2- Storing communication and teamwork skills'),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),

          )


      ),

    );
  }
}
