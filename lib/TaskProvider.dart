import 'package:flutter/material.dart';

class Taskprovider extends ChangeNotifier {
  int itemCount = 0;
  List <String> _tasks = [];

List <String> get tasks => _tasks;

void addTask(String newTask){
  _tasks.add(newTask + '${itemCount}');
  itemCount++;
  notifyListeners();
}
void removeTask(int index){
  _tasks.removeAt(index);
  notifyListeners();
}
}