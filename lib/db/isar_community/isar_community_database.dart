// import 'dart:io';

// import 'package:flutter/foundation.dart';
// import 'package:isar_community/isar.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:test_web_local_db/db/isar_community/models/student_db_model.dart';
// import 'package:test_web_local_db/entity/student.dart';

// import '../database.dart';

// class IsarCommunityDatabase implements Database {
//   late Isar _isar;

//   IsarCommunityDatabase._internal();

//   static final IsarCommunityDatabase _instance =
//       IsarCommunityDatabase._internal();

//   factory IsarCommunityDatabase() {
//     return _instance;
//   }

//   @override
//   Future<void> init() async {
//     final String dbDirPath;
//     if (!kIsWeb) {
//       final appDirPath = (await getApplicationDocumentsDirectory()).path;
//       dbDirPath = "$appDirPath/isar";
//       final dbDir = Directory(dbDirPath);
//       // Create dir if not existed
//       await dbDir.create();
//     } else {
//       dbDirPath = "";
//     }
//     _isar = await Isar.open([StudentDBModelSchema], directory: dbDirPath);
//   }

//   @override
//   Future<List<Student>> getAllStudent() async {
//     final students = await _isar.studentDBModels.where().findAll();
//     return students
//         .map(
//           (dbModel) =>
//               Student(id: dbModel.id, name: dbModel.name, old: dbModel.old),
//         )
//         .toList();
//   }

//   @override
//   Future<void> insertStudent(Student student) async {
//     final dbModel =
//         StudentDBModel()
//           ..id = student.id
//           ..name = student.name
//           ..old = student.old;
//     await _isar.writeTxn(() async {
//       await _isar.studentDBModels.put(dbModel);
//     });
//   }
// }
