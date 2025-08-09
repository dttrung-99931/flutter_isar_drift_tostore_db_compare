import 'package:drift/drift.dart';

class StudentDriftDBModel extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get old => integer()();
}
