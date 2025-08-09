import 'package:isar/isar.dart';

part 'student_db_model.g.dart';

@collection
class StudentDBModel {
  final String id;
  String? name;

  int? old;

  StudentDBModel({required this.id, this.name, this.old});
}
