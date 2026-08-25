import 'package:flutter/material.dart';

/// A task category. Stored on the Task as a plain String name so the saved
/// JSON stays readable and adding new categories later can't corrupt old data.
class TaskCategory {
  final String name;
  final Color color;
  final IconData icon;

  const TaskCategory(this.name, this.color, this.icon);

  static const personal =
      TaskCategory('Personal', Color(0xFF6366F1), Icons.person_outline);
  static const work =
      TaskCategory('Work', Color(0xFF0EA5E9), Icons.work_outline);
  static const study =
      TaskCategory('Study', Color(0xFF10B981), Icons.school_outlined);
  static const other =
      TaskCategory('Other', Color(0xFFF59E0B), Icons.label_outline);

  /// All selectable categories, in display order.
  static const List<TaskCategory> values = [personal, work, study, other];

  /// Looks up a category by name, falling back to [other] for anything
  /// unrecognised (e.g. data written by a future version).
  static TaskCategory fromName(String? name) {
    if (name == null) return personal;
    for (final c in values) {
      if (c.name == name) return c;
    }
    return other;
  }
}

class Task {
  final String id;
  String title;
  bool isDone;
  final DateTime createdAt;

  /// Optional deadline. Null means "no due date".
  DateTime? dueDate;

  /// Category name — matches a [TaskCategory.name].
  String category;

  Task({
    required this.id,
    required this.title,
    this.isDone = false,
    DateTime? createdAt,
    this.dueDate,
    this.category = 'Personal',
  }) : createdAt = createdAt ?? DateTime.now();

  TaskCategory get categoryInfo => TaskCategory.fromName(category);

  /// True when the due date has passed and the task still isn't done.
  bool get isOverdue {
    final due = dueDate;
    if (due == null || isDone) return false;
    final endOfDueDay = DateTime(due.year, due.month, due.day, 23, 59, 59);
    return endOfDueDay.isBefore(DateTime.now());
  }

  Task copyWith({
    String? title,
    bool? isDone,
    DateTime? dueDate,
    String? category,
    bool clearDueDate = false,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      createdAt: createdAt,
      dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      category: category ?? this.category,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'isDone': isDone,
        'createdAt': createdAt.toIso8601String(),
        'dueDate': dueDate?.toIso8601String(),
        'category': category,
      };

  /// Reads a task from JSON.
  ///
  /// Written defensively on purpose: tasks saved by v1 of this app have no
  /// 'dueDate' or 'category' keys at all. If this threw on those, every user
  /// upgrading from v1 would lose their entire list on first launch.
  factory Task.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(dynamic value) {
      if (value is String && value.isNotEmpty) {
        return DateTime.tryParse(value);
      }
      return null;
    }

    return Task(
      id: json['id']?.toString() ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      title: json['title']?.toString() ?? '',
      isDone: json['isDone'] == true,
      createdAt: parseDate(json['createdAt']) ?? DateTime.now(),
      dueDate: parseDate(json['dueDate']),
      category: json['category']?.toString() ?? 'Personal',
    );
  }
}
