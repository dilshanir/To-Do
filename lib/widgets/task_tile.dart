import 'package:flutter/material.dart';
import '../models/task.dart';

/// One row in the task list: checkbox, title (strikethrough when done),
/// and delete via the trailing icon or a left-swipe. See design.md.
class TaskTile extends StatelessWidget {
  final Task task;
  final ValueChanged<bool?> onToggle;
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: Theme.of(context).colorScheme.error,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Card(
          child: ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            leading: Checkbox(
              value: task.isDone,
              onChanged: onToggle,
            ),
            title: Text(
              task.title,
              style: TextStyle(
                decoration:
                    task.isDone ? TextDecoration.lineThrough : null,
                color: task.isDone ? Colors.grey[500] : null,
              ),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: onDelete,
            ),
          ),
        ),
      ),
    );
  }
}
