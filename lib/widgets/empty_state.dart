import 'package:flutter/material.dart';

/// Shown in place of the list. The message differs depending on *why* the
/// list is empty — a blank screen that says the same thing in every
/// situation reads as broken. See design-v2.md.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  /// No tasks at all.
  const EmptyState.noTasks({super.key})
      : icon = Icons.check_circle_outline,
        title = 'Nothing on your plate',
        subtitle = 'Tap + to add your first task';

  /// A category filter matched nothing.
  const EmptyState.noneInCategory(String category, {super.key})
      : icon = Icons.filter_list_off,
        title = 'No tasks in $category',
        subtitle = 'Try another category, or add one here';

  /// A search matched nothing.
  const EmptyState.noSearchResults(String query, {super.key})
      : icon = Icons.search_off,
        title = 'No matches',
        subtitle = 'Nothing found for "$query"';

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 30, color: scheme.primary),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w600,
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.4,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
