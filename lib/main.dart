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

            leading:Image.asset('image/iphone.jpg' ,width:60 ,
                height:60)

            ,title: const Text("iphone",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text('iphone is the stylist phone ever\n prise : 1000'),
            isThreeLine: true,
          ),
          ListTile(
            leading: Image.asset('image/pixel.jpg' ,width:60 ,
                height:60)
            , title: const Text("pixel",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text("pixel is the most featureful phone ever \n price : 800"),
            isThreeLine: true,
          ),
          ListTile(
            leading: Image.asset('image/laptop.jpg' ,width:60 ,
                height:60)
            , title: const Text("Laptop",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text("Laptop is the most productive development tool \n prise : 2000"),
            isThreeLine: true,
          ),
          ListTile(
            leading: Image.asset('image/tablet.jpg' ,width:60 ,
                height:60)
            , title: const Text("Tablet",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text("Tablet is the most uesful device ever from meeting \n prise : 1500"),
            isThreeLine: true,
          ),
          ListTile(
            leading: Image.asset('image/pen_drive.jpg' ,width:60 ,
                height:60)
            , title: const Text("Pendrive",style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text("iphone is the stylist phone over \n prise : 100"),
            isThreeLine: true,
          ),
        ],
      ),

    );
  }
}
