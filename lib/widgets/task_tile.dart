import 'package:flutter/material.dart';

import '../models/task.dart';
import '../theme/app_theme.dart';
import '../utils/date_format.dart';

/// One task, drawn as a rounded card with a category stripe, a custom
/// animated checkbox, and an optional due-date chip. See design-v2.md.
class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  /// Position in the list — used only to stagger the entry animation.
  final int index;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final category = task.categoryInfo;

    return TweenAnimationBuilder<double>(
      // Staggered fade + slide-in. Capped so item 40 isn't a second late.
      duration: Duration(milliseconds: 260 + (index.clamp(0, 8) * 30)),
      curve: Curves.easeOut,
      tween: Tween(begin: 0, end: 1),
      builder: (context, value, child) => Opacity(
        opacity: value.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, 12 * (1 - value)),
          child: child,
        ),
      ),
      child: Dismissible(
        key: ValueKey(task.id),
        direction: DismissDirection.endToStart,
        onDismissed: (_) => onDelete(),
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: scheme.errorContainer,
            borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          ),
          child: Icon(Icons.delete_outline, color: scheme.onErrorContainer),
        ),
        child: Material(
          color: theme.cardTheme.color,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          child: InkWell(
            onTap: onEdit,
            borderRadius: BorderRadius.circular(AppTheme.cardRadius),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Category colour stripe down the left edge.
                  Container(
                    width: 4,
                    decoration: BoxDecoration(
                      color: task.isDone
                          ? scheme.outlineVariant
                          : category.color,
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(AppTheme.cardRadius),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Checkbox(
                            checked: task.isDone,
                            color: category.color,
                            onTap: onToggle,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 200),
                                  style: TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w500,
                                    height: 1.3,
                                    color: task.isDone
                                        ? scheme.onSurface
                                            .withValues(alpha: 0.45)
                                        : scheme.onSurface,
                                    decoration: task.isDone
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                    decorationColor:
                                        scheme.onSurface.withValues(alpha: 0.45),
                                  ),
                                  child: Text(task.title),
                                ),
                                if (task.dueDate != null) ...[
                                  const SizedBox(height: 6),
                                  _DueChip(task: task),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Circular checkbox — an outlined ring that fills in when checked.
class _Checkbox extends StatelessWidget {
  final bool checked;
  final Color color;
  final VoidCallback onTap;

  const _Checkbox({
    required this.checked,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        // Enlarges the tap target without changing the visual size.
        padding: const EdgeInsets.all(2),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: checked ? color : Colors.transparent,
            border: Border.all(
              color: checked ? color : scheme.outline,
              width: 2,
            ),
          ),
          child: AnimatedScale(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutBack,
            scale: checked ? 1 : 0,
            child: const Icon(Icons.check, size: 14, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

/// Small pill under the title showing when the task is due.
class _DueChip extends StatelessWidget {
  final Task task;

  const _DueChip({required this.task});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final overdue = task.isOverdue;

    final color = overdue
        ? scheme.error
        : scheme.onSurfaceVariant.withValues(alpha: 0.9);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          overdue ? Icons.error_outline : Icons.calendar_today_outlined,
          size: 13,
          color: color,
        ),
        const SizedBox(width: 5),
        Text(
          formatDueDate(task.dueDate!),
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ],
    );
  }
}
