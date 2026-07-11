import 'package:app_mobile/models/assignment.dart';
import 'package:app_mobile/ui/AddAssignment.dart';
import 'package:flutter/material.dart';
import './Dashboard.dart';
import 'Assignment.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Assignment> _assignments = Assignment.sampleData();
  int _selectedIndex = 0;


  @override
  void initState() {
    super.initState();
    _assignments.sort((a, b) => a.deadline.compareTo(b.deadline));
  }

  void _onDelete(String id){
    setState(() {
      _assignments.removeWhere((a) => a.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("TaskTrack", style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: IconButton(
              onPressed: () async {
                final assignment = await Navigator.push<Assignment>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Addassignment(),
                  ),
                );

                if (assignment != null) {
                  setState(() {
                    _assignments.add(assignment);
                    _assignments.sort(
                      (a, b) => a.deadline.compareTo(b.deadline),
                    );
                  });
                }
              },
              icon: Icon(Icons.add),
            ),
          ),
        ],
      ),
      body: _selectedIndex == 0
          ? Dashboard(assignments: _assignments)
          : Subject(assignments: _assignments, onDelete: _onDelete),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.white,
        selectedFontSize: 14,
        unselectedFontSize: 14,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Assignment'),
        ],
      ),
    );
  }
}
