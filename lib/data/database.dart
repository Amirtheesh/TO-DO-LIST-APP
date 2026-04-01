

import 'package:hive_flutter/hive_flutter.dart';

class ToDoDataBase {
  // refernce our box
  List toDoList = [];
  final _myBox = Hive.box('myBox');

  // run this method if this is the 1st time opening this app
  void createInitialData() {
    toDoList = [
      ["Make Tutorial", false],
      ["Do Exercise", false],
    ];
  }

  // load the data from database

  void loadData() {
    toDoList = _myBox.get("TODOLIST");
  }

  void updateDataBase() {
    _myBox.put("TODOLIST", toDoList);
  }
}
