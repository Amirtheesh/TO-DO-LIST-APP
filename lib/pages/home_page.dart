import "package:flutter/material.dart";
import "package:flutteryt/data/database.dart";
import "package:flutteryt/util/dialog_box.dart";
import "package:flutteryt/util/todo_title.dart";
import "package:hive_flutter/hive_flutter.dart";

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _myBox = Hive.openBox('mybox');
  ToDoDataBase db = ToDoDataBase();

  @override
  void initState() {
    //if this is the 1st time ever openin app
    if (_myBox.get("TODOLIST") == null) {
      db.createInitialData();
    } else {
      // there alread exists data
      db.loadData();
    }
    super.initState();
  }

  // text controller
  final _controller = TextEditingController();
  //list of todo tasks

  //checkbox was tapped
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
  }

  // save new task
  void saveNewTask() {
    setState(() {
      db.toDoList.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
    db.updateDataBase();
  }

  // create a new task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  // delete task
  void deleteTask(int index) {
  setState(() {
    db.toDoList.removeAt(index);
  });
  db.updateDataBase(); // ✅ VERY IMPORTANT
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
  backgroundColor: Colors.yellow,
  title: const Text(
    'TO DO LIST',
    style: TextStyle(color: Colors.black),
  ),
  elevation: 0,
),


      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),

      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context, index) {
          return TodoTile(
            taskName: db.toDoList[index][0],
            taskCompleted: db.toDoList[index][1],
            onChanged: (value) => checkBoxChanged(value, index),
            deleteFunction: (context) => deleteTask(index),

          );
        },
      ),
    );
  }
}

extension on Future<Box<dynamic>> {
  get(String s) {}
}
