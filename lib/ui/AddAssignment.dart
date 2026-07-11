import 'package:app_mobile/models/assignment.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Addassignment extends StatefulWidget {
  const Addassignment({super.key});

  @override
  State<Addassignment> createState() => _AddassignmentState();
}

class _AddassignmentState extends State<Addassignment> {
  final TextEditingController pendingController = TextEditingController();
  AssignmentPriority priority = AssignmentPriority.low;
  AssignmentStatus status = AssignmentStatus.pending;
  String name = "";
  String course = "";
  double estimatedHours = 0.0;
  DateTime deadline = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Assignment")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: <Widget>[
            TextField(
              decoration: InputDecoration(
                labelText: 'Name Assignment',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.text,
              onChanged: (value) => {
                setState(() {
                  name = value;
                })
              },
            ),
            SizedBox(height: 15),
            TextField(
              decoration: InputDecoration(
                labelText: 'Course',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.text,
              onChanged: (value) => {
                setState(() {
                  course = value;
                })
              },
            ),
            SizedBox(height: 15),
            TextField(
              decoration: InputDecoration(
                labelText: 'Estimated Hours',
                border: OutlineInputBorder(),
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (value) => {
                setState(() {
                  estimatedHours = double.tryParse(value) ?? 0;
                })
              },
            ),
            SizedBox(height: 15),
            Align(
              child: Text(
                "Priority",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              alignment: AlignmentGeometry.centerLeft,
            ),
            SizedBox(height: 15),
            SegmentedButton<AssignmentPriority>(
              selected: {priority},
              segments: const [
                ButtonSegment<AssignmentPriority>(
                  value: AssignmentPriority.low,
                  label: Text('Low'),
                  icon: Icon(Icons.note),
                ),
                ButtonSegment<AssignmentPriority>(
                  value: AssignmentPriority.medium,
                  label: Text('Medium'),
                  icon: Icon(Icons.check_circle),
                ),
                ButtonSegment<AssignmentPriority>(
                  value: AssignmentPriority.high,
                  label: Text('High'),
                  icon: Icon(Icons.priority_high),
                ),
              ],
              onSelectionChanged: (Set<AssignmentPriority> value) {
                setState(() {
                  priority = value.first;
                });
              },
            ),
            SizedBox(height: 15),
            SizedBox(
              height: 50,
              width: 300,
              child: DropdownButton<AssignmentStatus>(
                value: status,
                onChanged: (AssignmentStatus? value) {
                  if (value == null) return;
                  setState(() {
                    status = value;
                  });
                },
                items: const [
                  DropdownMenuItem(
                    value: AssignmentStatus.pending,
                    child: Text('Pending'),
                  ),
                  DropdownMenuItem(
                    value: AssignmentStatus.completed,
                    child: Text('Completed'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: pendingController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Deadline',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.calendar_today),
              ),
              keyboardType: TextInputType.datetime,
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: deadline,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100),
                );

                if (pickedDate != null) {
                  setState(() {
                    deadline = pickedDate;
                    pendingController.text =
                        "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                  });
                }
              },
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
               final assignment = Assignment(
                  id: DateTime.now().toString(),
                  title: name,
                  course: course,
                  deadline: deadline,
                  estimatedHours: estimatedHours,
                  status: status,
                  priority: priority,
                );
                Navigator.pop(context, assignment);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(Icons.save, color: Colors.white, size: 20),
                  SizedBox(width: 10),
                  Text(
                    "Save Assignment",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: EdgeInsets.all(10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
