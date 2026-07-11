import 'package:flutter/material.dart';

enum AssignmentPriority {
  low('Low', Colors.green, Icons.keyboard_arrow_down),
  medium('Medium', Colors.orange, Icons.drag_handle),
  high('High', Colors.red, Icons.priority_high);

  const AssignmentPriority(this.label, this.color, this.icon);

  final String label;
  final Color color;
  final IconData icon;
}

enum AssignmentStatus {
  pending('Pending', Colors.blue, Icons.pending_actions),
  completed('Completed', Colors.green, Icons.task_alt);

  const AssignmentStatus(this.label, this.color, this.icon);

  final String label;
  final Color color;
  final IconData icon;
}

class Assignment {
  const Assignment({
    required this.id,
    required this.title,
    required this.course,
    required this.deadline,
    required this.estimatedHours,
    required this.priority,
    required this.status,
  });

  final String id;

  // Tên bài tập
  final String title;

  // Tên môn học
  final String course;

  // Hạn nộp bài
  final DateTime deadline;

  // Số giờ ước tính để hoàn thành bài tập
  final double estimatedHours;

  // Mức độ ưu tiên của bài tập
  final AssignmentPriority priority;

  // Trạng thái của bài tập (đang chờ hoặc đã hoàn thành)
  final AssignmentStatus status;

  bool get isCompleted => status == AssignmentStatus.completed;

  // Xác định xem bài tập có gấp không (hạn nộp trong vòng 2 ngày và chưa hoàn thành)
  bool isUrgent(DateTime now) {
    if (isCompleted) {
      return false;
    }

    final today = DateTime(now.year, now.month, now.day);
    final dueDate = DateTime(deadline.year, deadline.month, deadline.day);
    final daysUntilDue = dueDate.difference(today).inDays;
    return daysUntilDue >= 0 && daysUntilDue <= 2;
  }

  Assignment markCompleted() {
    return Assignment(
      id: id,
      title: title,
      course: course,
      deadline: deadline,
      estimatedHours: estimatedHours,
      priority: priority,
      status: AssignmentStatus.completed,
    );
  }

  String get formattedDeadline {
    return '${deadline.day}/${deadline.month}/${deadline.year}';
  }

  static List<Assignment> sampleData() {
    final now = DateTime.now();
    return [
      Assignment(
        id: 'a1',
        title: 'Flutter Lab',
        course: 'CT484',
        deadline: now.add(const Duration(days: 1)),
        estimatedHours: 4.0,
        priority: AssignmentPriority.high,
        status: AssignmentStatus.pending,
      ),
      Assignment(
        id: 'a2',
        title: 'Database Report',
        course: 'CT467',
        deadline: now.add(const Duration(days: 4)),
        estimatedHours: 3.5,
        priority: AssignmentPriority.medium,
        status: AssignmentStatus.pending,
      ),
      Assignment(
        id: 'a3',
        title: 'Mobile Quiz',
        course: 'CT484',
        deadline: now.subtract(const Duration(days: 1)),
        estimatedHours: 1.0,
        priority: AssignmentPriority.low,
        status: AssignmentStatus.completed,
      ),
      Assignment(
        id: 'a4',
        title: 'UI Prototype',
        course: 'CT188',
        deadline: now,
        estimatedHours: 5.0,
        priority: AssignmentPriority.high,
        status: AssignmentStatus.pending,
      ),
      Assignment(
        id: 'a5',
        title: 'Network Homework',
        course: 'CT292',
        deadline: now.add(const Duration(days: 8)),
        estimatedHours: 2.5,
        priority: AssignmentPriority.low,
        status: AssignmentStatus.pending,
      ),
    ];
  }
}
