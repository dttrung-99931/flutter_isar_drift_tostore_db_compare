import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:test_web_local_db/db/database.dart';
import 'package:test_web_local_db/db/tostore/models/student_tostore_db_model.dart';
import 'package:test_web_local_db/entity/student.dart';
import 'package:tostore/tostore.dart';

class ToStoreDatabasse implements Database {
  static const String studentTable = 'students';
  late final ToStore _db;

  @override
  Future<void> init() async {
    String? dbPath;
    if (!kIsWeb) {
      dbPath = '${(await getApplicationDocumentsDirectory()).path}/tostore';
    }
    _db = ToStore(
      dbPath: dbPath,
      config: DataStoreConfig(enableAutoRepair: true),
      schemas: [
        TableSchema(
          name: studentTable,
          primaryKeyConfig: PrimaryKeyConfig(name: 'localId'),
          fields: [
            FieldSchema(name: 'id', type: DataType.integer),
            FieldSchema(name: 'name', type: DataType.text),
            FieldSchema(name: 'age', type: DataType.integer),
          ],
        ),
      ],
    );
    await _db.initialize();
  }

  @override
  Future<List<Student>> getAllStudent() async {
    final result = await _db.query(studentTable);
    return result.data
        .map(
          (json) =>
              StudentToStoreDbModel.fromJson(Map<String, dynamic>.from(json)),
        )
        .map((model) => Student(id: 0, name: model.name, old: model.age))
        .toList();
  }

  @override
  Future<void> insertStudent(Student student) async {
    final model = StudentToStoreDbModel(
      id: student.id,
      name: student.name,
      age: student.old,
    );
    await _db.insert(studentTable, model.toJson());
  }
}
