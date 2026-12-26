import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:todo/data.dart';
import 'package:todo/main.dart';

class EditTaskScreen extends StatefulWidget {
  const EditTaskScreen({super.key});

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final TextEditingController controller = TextEditingController();

  Priority selectedPriority = Priority.low;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);

    return Scaffold(
      backgroundColor: themeData.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: themeData.colorScheme.surface,
        title: Text(
          'Edit Task',
          style: TextStyle(color: themeData.colorScheme.onSurface),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: themeData.colorScheme.onSurface),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          if (controller.text.isNotEmpty) {
            final task = Task();

            task.naem = controller.text;
            task.priority = selectedPriority;

            final Box<Task> box = Hive.box<Task>(taskBoxName);
            await box.add(task);

            if (!context.mounted) return;
            Navigator.of(context).pop();
          }
        },
        label: Row(
          children: [Text('Save Changes'), Icon(Icons.check, size: 20)],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: PriorityCheckBox(
                    label: 'High',
                    color: Colors.red,
                    isSelected: selectedPriority == Priority.high,
                    onTap: () {
                      setState(() {
                        selectedPriority = Priority.high;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: PriorityCheckBox(
                    label: 'Normal',
                    color: Colors.orange,
                    isSelected: selectedPriority == Priority.medium,
                    onTap: () {
                      setState(() {
                        selectedPriority = Priority.medium;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: PriorityCheckBox(
                    label: 'Low',
                    color: Colors.blue,
                    isSelected: selectedPriority == Priority.low,
                    onTap: () {
                      setState(() {
                        selectedPriority = Priority.low;
                      });
                    },
                  ),
                ),
              ],
            ),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                label: Text('Add a task today...'),
                border: InputBorder.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PriorityCheckBox extends StatelessWidget {
  final String label;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const PriorityCheckBox({
    super.key,
    required this.label,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : null,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            width: 2,
            color: isSelected ? color : secondaryTextColor.withOpacity(0.2),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSelected) Icon(Icons.check, color: color, size: 16),
            const SizedBox(width: 4),
            Text(label, style: TextStyle(color: isSelected ? color : null)),
          ],
        ),
      ),
    );
  }
}
