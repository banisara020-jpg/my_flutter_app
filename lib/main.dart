import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}
class MyApp extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      title: 'product Listing',
      debugShowCheckedModeBanner: false,
      home:ProductListpage() ,
    );
  }
}
class ProductListpage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Listpage"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Container(
              width: 60,
              height: 60,
              color: Colors.pinkAccent,
              alignment: Alignment.center,
              child: const Text("iphone", style: TextStyle(color: Colors.white,
                  fontSize: 12),),
            )
            , title: const Text("iphone",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text('iphone is the stylist phone ever\n prise : 1000'),
            isThreeLine: true,
          ),
          ListTile(
            leading: Container(
              width: 60,
              height: 60,
              color: Colors.blue,
              alignment: Alignment.center,
              child: const Text("pixel", style: TextStyle(color: Colors.white,
                  fontSize: 12),),
            )
            , title: const Text("pixel",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text("pixel is the most featureful phone ever \n price : 800"),
            isThreeLine: true,
          ),
          ListTile(
            leading: Container(
              width: 60,
              height: 60,
              color: Colors.green,
              alignment: Alignment.center,
              child: const Text("Laptop", style: TextStyle(color: Colors.white,
                  fontSize: 12),),
            )
            , title: const Text("Laptop",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text("Laptop is the most productive development tool \n prise : 2000"),
            isThreeLine: true,
          ),
          ListTile(
            leading: Container(
              width: 60,
              height: 60,
              color: Colors.amber,
              alignment: Alignment.center,
              child: const Text("Tablet", style: TextStyle(color: Colors.white,
                  fontSize: 12),),
            )
            , title: const Text("Tablet",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text("Tablet is the most uesful device ever from meeting \n prise : 1500"),
            isThreeLine: true,
          ),
          ListTile(
            leading: Container(
              width: 60,
              height: 60,
              color: Colors.deepOrange,
              alignment: Alignment.center,
              child: const Text("Pendrive", style: TextStyle(color: Colors.white,
                  fontSize: 12),),
            )
            , title: const Text("Pendrive",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text("iphone is the stylist phone over \n prise : 100"),
            isThreeLine: true,
          ),
        ],
      ),

    );
  }
}

