import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:test_web_local_db/db/isar/models/student_db_model.dart';
import 'package:test_web_local_db/entity/student.dart';

import '../database.dart';

class IsarDatabase implements Database {
  late Isar _isar;

  IsarDatabase._internal();

  static final IsarDatabase _instance = IsarDatabase._internal();

  factory IsarDatabase() {
    return _instance;
  }

  @override
  Future<void> init() async {
    final String dbDirPath;
    if (!kIsWeb) {
      final appDirPath = (await getApplicationDocumentsDirectory()).path;
      dbDirPath = "$appDirPath/isarr";
      final dbDir = Directory(dbDirPath);
      // Create dir if not existed
      await dbDir.create();
    } else {
      dbDirPath = Isar.sqliteInMemory;
      await Isar.initialize();
    }
    try {
      _isar = Isar.open(
        schemas: [StudentDBModelSchema],
        directory: dbDirPath,
        engine: IsarEngine.isar,
      );
    } catch (e) {
      log(e.toString(), stackTrace: StackTrace.current);
    }
  }

  @override
  Future<List<Student>> getAllStudent() async {
    final students = await _isar.studentDBModels.where().findAllAsync();
    return students
        .map(
          (dbModel) => Student(
            id: int.parse(dbModel.id ?? '0'),
            name: dbModel.name ?? '',
            old: dbModel.old ?? 0,
          ),
        )
        .toList();
  }

  @override
  Future<void> insertStudent(Student student) async {
    final dbModel =
        StudentDBModel(id: student.id.toString())
          ..name = student.name
          ..old = student.old;
    await _isar.writeAsync((_) async {
      _isar.studentDBModels.put(dbModel);
    });
  }
}
