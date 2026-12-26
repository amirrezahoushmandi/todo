import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:todo/data.dart';
import 'package:todo/main.dart';

class TrashScreen extends StatelessWidget {
  const TrashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Task>(taskBoxName);
    final themeData = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Trash')),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, box, child) {
          final deletedTasks = box.values
              .where((task) => task.isDeleted)
              .toList();

          if (deletedTasks.isEmpty) {
            return const Center(child: Text('Trash is empty'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: deletedTasks.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final task = deletedTasks[index];

              return Container(
                height: 75,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: themeData.colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        task.naem,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        task.isDeleted = false;
                        await task.save();
                      },
                      icon: const Icon(Icons.restore, color: Colors.green),
                      tooltip: 'Restore',
                    ),
                    IconButton(
                      onPressed: () async {
                        await task.delete();
                      },
                      icon: const Icon(Icons.delete_forever, color: Colors.red),
                      tooltip: 'Delete permanently',
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
