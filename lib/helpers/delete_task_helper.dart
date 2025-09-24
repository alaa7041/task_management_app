import 'package:flutter/material.dart';

/// Show a confirm dialog. Returns true if user confirmed deletion.
Future<bool?> showDeleteConfirmation(BuildContext context, String taskTitle) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Confirm Deletion'),
      content: Text("Are you sure you want to delete '$taskTitle'?"),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
        ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
      ],
    ),
  );
}

/// Show a SnackBar with Undo action.
/// `onUndo` should restore the removed item.
void showUndoSnackBar({
  required BuildContext context,
  required String deletedTaskTitle,
  required VoidCallback onUndo,
}) {
  // Clear existing snackbars so Undo refers to the latest delete.
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text("Deleted '$deletedTaskTitle'"),
      action: SnackBarAction(label: 'Undo', onPressed: onUndo),
      duration: const Duration(seconds: 4),
    ),
  );
}
