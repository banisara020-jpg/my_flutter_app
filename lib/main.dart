import 'package:flutter/material.dart';

void main() {
  runApp(const ToDoApp());
}

class ToDoApp extends StatefulWidget {
  const ToDoApp({super.key});

  @override
  State<ToDoApp> createState() => _ToDoAppState();
}

class _ToDoAppState extends State<ToDoApp> {
  final List<String>_todos=[];
  void _addToDoltem(String task){
    if(task.isEmpty){setState(() {
      _todos.add(task);
    });
    }}
  void_removeTodoItem(int index){
    setState(() {
      _todos.removeAt(index);
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('simple TO_Do App'),),
        body: Column(
          children: <Widget>[
            TextField(
              onSubmitted:_addToDoltem ,
              decoration: InputDecoration(
                  labelText: 'Enter a new task'
              ),
            ),
            Expanded(child: ListView.builder(itemCount:_todos.length,
              itemBuilder: (context,index){
                return ListTile(
                  title: Text(_todos[index]),

                  trailing: Icon(Icons.delete),
                  onLongPress: ()=>void_removeTodoItem(index),
                );
              },),
            )
          ],
        ),
      ),
    );
  }
}

