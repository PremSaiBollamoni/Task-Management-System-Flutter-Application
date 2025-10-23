import 'package:flutter/material.dart';
import 'package:taskmanagementsystem/models/task.dart';
import 'package:taskmanagementsystem/utils/constants.dart';

class PriorityBadge extends StatelessWidget {
  final Priority priority;
  final bool small;

  const PriorityBadge({
    Key? key,
    required this.priority,
    this.small = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final priorityText = _getPriorityText(priority);
    final priorityColor = _getPriorityColor(priority);
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 6.0 : 8.0,
        vertical: small ? 2.0 : 4.0,
      ),
      decoration: BoxDecoration(
        color: Color(priorityColor),
        borderRadius: BorderRadius.circular(small ? 4.0 : 6.0),
      ),
      child: Text(
        priorityText,
        style: TextStyle(
          color: Colors.white,
          fontSize: small ? 10.0 : 12.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _getPriorityText(Priority priority) {
    switch (priority) {
      case Priority.low:
        return AppStrings.low;
      case Priority.medium:
        return AppStrings.medium;
      case Priority.high:
        return AppStrings.high;
    }
  }

  int _getPriorityColor(Priority priority) {
    switch (priority) {
      case Priority.low:
        return AppColors.lowPriority;
      case Priority.medium:
        return AppColors.mediumPriority;
      case Priority.high:
        return AppColors.highPriority;
    }
  }
}