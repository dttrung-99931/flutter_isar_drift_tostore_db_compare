import 'package:flutter/material.dart';
import 'package:test_web_local_db/db/database.dart';
import 'package:test_web_local_db/screen/student_management_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: DefaultTabController(
        length: DatabaseType.values.length,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Student Management (All DBs)'),
            bottom: TabBar(
              tabs:
                  DatabaseType.values
                      .map((type) => Tab(text: type.name.toUpperCase()))
                      .toList(),
            ),
          ),
          body: TabBarView(
            children:
                DatabaseType.values
                    .map((type) => StudentManagementScreen(databaseType: type))
                    .toList(),
          ),
        ),
      ),
    );
  }
}
