import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:test_web_local_db/db/database.dart';
import 'package:test_web_local_db/db/drift/models/student_drift_db_model.dart';
import 'package:test_web_local_db/db/isar/models/student_db_model.dart';
import 'package:test_web_local_db/entity/student.dart';

part 'drift_database.g.dart';

@DriftDatabase(tables: [StudentDriftDBModel])
class AppDriftDatabase extends _$AppDriftDatabase implements Database {
  AppDriftDatabase([QueryExecutor? executor])
    : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'drift_test',
      native: DriftNativeOptions(
        databaseDirectory:
            () => getApplicationDocumentsDirectory().then(
              (appDir) => Directory('${appDir.path}/drift'),
            ),
      ),
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
      // web: DriftWebOptions(
      //   sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      //   driftWorker: Uri.parse('drift_worker.js'),
      //   onResult: (result) {
      //     if (result.missingFeatures.isNotEmpty) {
      //       debugPrint(
      //         'Using ${result.chosenImplementation} due to unsupported '
      //         'browser features: ${result.missingFeatures}',
      //       );
      //     }
      //   },
      // ),
    );
  }

  @override
  Future<void> init() async {
    // Init in constructor
  }

  @override
  Future<List<Student>> getAllStudent() async {
    final List<StudentDriftDBModelData> models =
        await select(studentDriftDBModel).get();
    return models
        .map((e) => Student(id: e.id, name: e.name, old: e.old))
        .toList();
  }

  @override
  Future<void> insertStudent(Student student) async {
    await into(studentDriftDBModel).insert(
      StudentDriftDBModelCompanion.insert(name: student.name, old: student.old),
    );
    await update(studentDriftDBModel).replace(
      StudentDriftDBModelCompanion.insert(name: student.name, old: student.old),
    );
  }
}
