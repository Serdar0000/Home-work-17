import 'package:flutter/material.dart';
import 'package:hw17/TaskProvider.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<Taskprovider>().tasks;
    return Scaffold(
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return  ListTile(
            leading: const Icon(Icons.task_alt),
            title: Text(tasks[index]),
            onLongPress: () {
            context.read<Taskprovider>().removeTask(index);
            ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Задача удалена')),
         );
            },
          );
        },
      ),
        
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<Taskprovider>().addTask('Новая задача ');
        },
        child: const Icon(Icons.add),
        ),
        );
  }
}