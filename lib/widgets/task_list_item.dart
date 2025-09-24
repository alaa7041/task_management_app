import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskListItem extends StatelessWidget {
  final Task task;
  final int index;
  final ValueChanged<bool?> onChanged;

  const TaskListItem({
    Key? key,
    required this.task,
    required this.index,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Checkbox(
        value: task.completed,
        onChanged: onChanged,
      ),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: task.completed ? TextDecoration.lineThrough : TextDecoration.none,
          color: task.completed ? Colors.grey : null,
        ),
      ),
      // Drag handle that only starts reorder when user drags this icon.
      trailing: ReorderableDragStartListener(
        index: index,
        child: const Padding(
          padding: EdgeInsets.only(left: 8.0),
          child: Icon(Icons.drag_handle),
        ),
      ),
    );
  }
}
