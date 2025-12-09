import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('مسبحة الكترونية'),),
        body: CounterPage(),
      ),
    );
  }
}
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter1 =0 ;
  int counter2 =0 ;
  int counter3 = 0 ;
  void increment1 (){
    setState(() {
      counter1++;
    });
  }
  /* void reset1(){
    setState(() {
      counter1 =0 ;
    });
  }*/
  void increment2 (){
    setState(() {
      counter2++;
    });
  }
  /*void reset2(){
    setState(() {
      counter2 =0 ;
    });*/
  void increment3 (){
    setState(() {
      counter3++;
    });
  }
  /* void reset3(){
      setState(() {
        counter3 =0 ;
      });*/
  /*void dispose(){
    super.dispose();
  }*/
  @override
  Widget build(BuildContext context) {

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('سبحان الله : $counter1'),
        ElevatedButton(onPressed: increment1, child: Text('عد'))
        //, ElevatedButton(onPressed: reset1, child:Text('تصفير'))
        ,SizedBox(height: 20,)
        ,Text('الحمد لله : $counter2'),
        ElevatedButton(onPressed:  increment2, child: Text('عد'))
        //, ElevatedButton(onPressed: reset2, child:Text('تصفير'))
        ,SizedBox(height: 20,)
        ,Text('الله اكبر : $counter3'),
        ElevatedButton(onPressed:  increment3, child: Text('عد'))
        //, ElevatedButton(onPressed: reset3, child:Text('تصفير'))
        ,SizedBox(height: 20,)

      ],
    );
  }
}


