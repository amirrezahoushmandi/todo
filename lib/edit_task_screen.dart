import 'package:flutter/material.dart';
import 'package:todo/data.dart';

class EditTaskScreen extends StatelessWidget {
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Task')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          final task = Task();
          task.naem = controller.text;
          task.priority = Priority.low;
          task.save();
          Navigator.of(context).pop();
        },
        label: Text('Save Changes'),
      ),
      body: Column(
        children: [
          TextField(
            controller: controller,
            decoration: InputDecoration(label: Text('add a task today')),
          ),
        ],
      ),
    );
  }
}