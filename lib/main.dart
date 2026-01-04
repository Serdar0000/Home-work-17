import 'package:flutter/material.dart';
import 'package:hw17/TaskProvider.dart';
import 'package:hw17/homescreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:(_) => Taskprovider(),
    child:
    MaterialApp(
      title: 'Flutter Demo',
      home: const Homescreen(),
    ),);
  }
}

