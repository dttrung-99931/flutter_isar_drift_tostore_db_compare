import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:test_web_local_db/db/database.dart';
import 'package:test_web_local_db/entity/student.dart';

class StudentManagementScreen extends StatefulWidget {
  const StudentManagementScreen({super.key, required this.databaseType});
  final DatabaseType databaseType;

  @override
  State<StudentManagementScreen> createState() =>
      _StudentManagementScreenState();
}

class _StudentManagementScreenState extends State<StudentManagementScreen> {
  late final Database _database;
  List<Student> _students = [];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _database = Database.of(widget.databaseType);
    _initDb();
  }

  bool _dbInitialized = false;
  bool _dbInitError = false;

  Future<void> _initDb() async {
    try {
      await _database.init();
      await _loadStudents();
      setState(() {
        _dbInitialized = true;
      });
    } catch (e) {
      setState(() {
        _dbInitError = true;
      });
    }
  }

  Future<void> _loadStudents() async {
    final students = await _database.getAllStudent();
    setState(() {
      _students = students;
    });
  }

  Future<void> _addStudent() async {
    final name = _nameController.text.trim();
    final age = int.tryParse(_ageController.text.trim());
    if (name.isEmpty || age == null) return;

    final student = Student(name: name, old: age);
    await _database.insertStudent(student);
    _nameController.clear();
    _ageController.clear();
    await _loadStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Management')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child:
            _dbInitError
                ? const Center(child: Text('Failed to initialize database.'))
                : !_dbInitialized
                ? const Center(child: CircularProgressIndicator())
                : Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                              labelText: 'Name',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _ageController,
                            decoration: const InputDecoration(labelText: 'Age'),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: _addStudent,
                          child: const Text('Add'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child:
                          _students.isEmpty
                              ? const Center(child: Text('No students found.'))
                              : ListView.builder(
                                itemCount: _students.length,
                                itemBuilder: (context, index) {
                                  final student = _students[index];
                                  return ListTile(
                                    title: Text(student.name),
                                    subtitle: Text('Age: ${student.old}'),
                                  );
                                },
                              ),
                    ),
                  ],
                ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }
}
