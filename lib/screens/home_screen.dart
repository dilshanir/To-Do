import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../utils/date_format.dart';
import '../widgets/empty_state.dart';
import '../widgets/progress_header.dart';
import '../widgets/task_sheet.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const HomeScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _storage = StorageService();
  final _searchController = TextEditingController();

  List<Task> _tasks = [];
  bool _loading = true;

  /// null = the "All" filter chip.
  String? _categoryFilter;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final tasks = await _storage.loadTasks();
    if (!mounted) return;
    setState(() {
      _tasks = tasks;
      _loading = false;
    });
  }

  void _persist() => _storage.saveTasks(_tasks);

  // ---------------------------------------------------------------- actions

  Future<void> _addTask() async {
    final task = await showTaskSheet(context);
    if (task == null) return;
    setState(() => _tasks.insert(0, task));
    _persist();
  }

  Future<void> _editTask(Task task) async {
    final updated = await showTaskSheet(context, existing: task);
    if (updated == null) return;
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return;
    setState(() => _tasks[index] = updated);
    _persist();
  }

  void _toggleTask(Task task) {
    setState(() => task.isDone = !task.isDone);
    _persist();
  }

  void _deleteTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return;

    setState(() => _tasks.removeAt(index));
    _persist();

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${task.title}"'),
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              // Put it back where it was, not at the top.
              setState(() => _tasks.insert(index.clamp(0, _tasks.length), task));
              _persist();
            },
          ),
        ),
      );
  }

  void _cycleTheme() {
    final next = switch (widget.themeMode) {
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
      ThemeMode.system => ThemeMode.light,
    };
    widget.onThemeModeChanged(next);
  }

  // ---------------------------------------------------------------- derived

  /// Tasks after the category filter and search query are applied, sorted.
  List<Task> get _visibleTasks {
    final query = _query.trim().toLowerCase();

    final filtered = _tasks.where((task) {
      final matchesCategory =
          _categoryFilter == null || task.category == _categoryFilter;
      final matchesQuery =
          query.isEmpty || task.title.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();

    filtered.sort((a, b) {
      // 1. Incomplete before complete.
      if (a.isDone != b.isDone) return a.isDone ? 1 : -1;

      // 2. Then by due date, soonest first. No due date sorts last.
      final aDue = a.dueDate;
      final bDue = b.dueDate;
      if (aDue != null && bDue != null && aDue != bDue) {
        return aDue.compareTo(bDue);
      }
      if (aDue != null && bDue == null) return -1;
      if (aDue == null && bDue != null) return 1;

      // 3. Then newest first.
      return b.createdAt.compareTo(a.createdAt);
    });

    return filtered;
  }

  Widget _buildEmptyState() {
    if (_query.trim().isNotEmpty) {
      return EmptyState.noSearchResults(_query.trim());
    }
    if (_categoryFilter != null) {
      return EmptyState.noneInCategory(_categoryFilter!);
    }
    return const EmptyState.noTasks();
  }

  // ------------------------------------------------------------------ build

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final visible = _visibleTasks;
    final doneCount = _tasks.where((t) => t.isDone).length;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addTask,
        icon: const Icon(Icons.add),
        label: const Text('New task'),
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ----------------------------------------------- header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppTheme.screenPadding,
                      12,
                      AppTheme.screenPadding,
                      0,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                greeting(now),
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.5,
                                  color: scheme.onSurface,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                formatHeaderDate(now),
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: _cycleTheme,
                          tooltip: 'Theme: ${widget.themeMode.name}',
                          icon: Icon(
                            switch (widget.themeMode) {
                              ThemeMode.light => Icons.light_mode_outlined,
                              ThemeMode.dark => Icons.dark_mode_outlined,
                              ThemeMode.system => Icons.brightness_auto_outlined,
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  // --------------------------------------------- progress
                  if (_tasks.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.screenPadding,
                      ),
                      child: ProgressHeader(
                        done: doneCount,
                        total: _tasks.length,
                      ),
                    ),
                  ],

                  // ----------------------------------------------- search
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.screenPadding,
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) => setState(() => _query = value),
                      decoration: InputDecoration(
                        hintText: 'Search tasks',
                        prefixIcon: const Icon(Icons.search, size: 20),
                        suffixIcon: _query.isEmpty
                            ? null
                            : IconButton(
                                icon: const Icon(Icons.close, size: 18),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _query = '');
                                  FocusScope.of(context).unfocus();
                                },
                              ),
                      ),
                    ),
                  ),

                  // ------------------------------------------ filter chips
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 36,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.screenPadding,
                      ),
                      children: [
                        _FilterChip(
                          label: 'All',
                          color: scheme.primary,
                          selected: _categoryFilter == null,
                          onTap: () => setState(() => _categoryFilter = null),
                        ),
                        for (final c in TaskCategory.values) ...[
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: c.name,
                            color: c.color,
                            selected: _categoryFilter == c.name,
                            onTap: () =>
                                setState(() => _categoryFilter = c.name),
                          ),
                        ],
                      ],
                    ),
                  ),

                  // ------------------------------------------------- list
                  const SizedBox(height: 14),
                  Expanded(
                    child: visible.isEmpty
                        ? _buildEmptyState()
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(
                              AppTheme.screenPadding,
                              0,
                              AppTheme.screenPadding,
                              // Clears the floating action button.
                              100,
                            ),
                            itemCount: visible.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final task = visible[index];
                              return TaskTile(
                                task: task,
                                index: index,
                                onToggle: () => _toggleTask(task),
                                onEdit: () => _editTask(task),
                                onDelete: () => _deleteTask(task),
                              );
                            },
                          ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// A pill-shaped category filter chip.
class _FilterChip extends StatelessWidget {
  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? color : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: selected
                ? color
                : scheme.outlineVariant.withValues(alpha: 0.8),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? Colors.white : scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
