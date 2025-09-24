import 'package:flutter/material.dart';

import '../helpers/delete_task_helper.dart';
import '../models/task_model.dart';
import '../widgets/task_list_item.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  List<Task> tasks = [
    Task(id: '1', title: 'Buy groceries'),
    Task(id: '2', title: 'Finish Flutter project'),
    Task(id: '3', title: 'Call the doctor'),
  ];

  Task? _recentlyDeletedTask;
  int? _recentlyDeletedIndex;

  void _toggleCompleted(Task task, bool? value) {
    setState(() {
      task.completed = value ?? false;
    });
  }
  void _handleOnDismissed(Task task) {
    final removedIndex = tasks.indexWhere((t) => t.id == task.id);
    if (removedIndex == -1) return;

    setState(() {
      _recentlyDeletedTask = tasks.removeAt(removedIndex);
      _recentlyDeletedIndex = removedIndex;
    });

    showUndoSnackBar(
      context: context,
      deletedTaskTitle: _recentlyDeletedTask!.title,
      onUndo: () {
        if (_recentlyDeletedTask != null && _recentlyDeletedIndex != null) {
          setState(() {
            tasks.insert(_recentlyDeletedIndex!, _recentlyDeletedTask!);
            _recentlyDeletedTask = null;
            _recentlyDeletedIndex = null;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Manager'),
        centerTitle: true,
        elevation: 2,
      ),
      body: ReorderableListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: tasks.length,
        onReorder: (oldIndex, newIndex) {
          setState(() {
            if (newIndex > oldIndex) newIndex--;
            final item = tasks.removeAt(oldIndex);
            tasks.insert(newIndex, item);
          });
        },
        itemBuilder: (context, index) {
          final task = tasks[index];
          return Card(
            key: ValueKey('card_${task.id}'),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: Dismissible(
              key: ValueKey('dismissible_${task.id}'),
              direction: DismissDirection.endToStart,
              confirmDismiss: (_) async {
                final confirmed =
                    await showDeleteConfirmation(context, task.title);
                return confirmed == true;
              },
              onDismissed: (_) {
                _handleOnDismissed(task);
              },
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              child: TaskListItem(
                task: task,
                index: index,
                onChanged: (v) => _toggleCompleted(task, v),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addTask() {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    setState(() {
      tasks.add(Task(id: id, title: 'New task ${tasks.length + 1}'));
    });
  }
}
