import 'package:app_mobile/models/assignment.dart';
import 'package:flutter/material.dart';

class Subject extends StatelessWidget {
  const Subject({super.key, required this.assignments, required this.onDelete});
  final void Function(String id) onDelete;
  final List<Assignment> assignments;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: assignments.length,
      itemBuilder: (context, index) =>
          AssignmentCard(assignment: assignments[index], onDelete: onDelete,),
    );
  }
}

class AssignmentCard extends StatelessWidget {
  const AssignmentCard({super.key, required this.assignment, required this.onDelete});
  final void Function(String id) onDelete;
  final Assignment assignment;
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: SizedBox(
          height: 100,
          width: 450,
          child: Card(
            child: Padding(
              padding: const EdgeInsetsGeometry.only(
                left: 20,
                right: 20,
                top: 10,
                bottom: 10,
              ),
              child: Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Icon(
                    assignment.priority.icon,
                    size: 25,
                    color: assignment.priority.color,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        "${assignment.title}",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          decoration: assignment.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      Text(
                        "${assignment.course} - ${assignment.formattedDeadline}",
                        style: TextStyle(fontSize: 17, color: Colors.grey),
                      ),
                      Text(
                        "${assignment.priority.label} - ${assignment.estimatedHours}h",
                        style: TextStyle(fontSize: 17, color: Colors.grey),
                      ),
                    ],
                  ),
                  Icon(
                    assignment.status.icon,
                    size: 25,
                    color: assignment.status.color,
                  ),
                  IconButton(
                    onPressed: () => {onDelete(assignment.id)},
                    icon: Icon(Icons.delete, size: 25, color: Colors.red),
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
