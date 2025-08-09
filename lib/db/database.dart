import 'package:test_web_local_db/db/drift/drift_database.dart';
import 'package:test_web_local_db/db/isar/isar_database.dart';
import 'package:test_web_local_db/db/isar_community/isar_community_database.dart';
import 'package:test_web_local_db/db/tostore/tosstore_databasse.dart';
import 'package:test_web_local_db/entity/student.dart';

abstract class Database {
  Future<void> init();

  Future<void> insertStudent(Student student);

  Future<List<Student>> getAllStudent();

  static Database of(DatabaseType type) {
    switch (type) {
      // case DatabaseType.isarCommunity:
      //   return IsarCommunityDatabase();
      case DatabaseType.isar:
        return IsarDatabase();
      case DatabaseType.drift:
        return AppDriftDatabase();
      case DatabaseType.toStore:
        return ToStoreDatabasse();
    }
  }
}

enum DatabaseType {
  isar,

  // isarCommunity,
  drift,
  toStore,
}
