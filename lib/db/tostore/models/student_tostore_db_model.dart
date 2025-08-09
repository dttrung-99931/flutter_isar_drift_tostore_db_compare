import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_tostore_db_model.freezed.dart';
part 'student_tostore_db_model.g.dart';

@freezed
abstract class StudentToStoreDbModel with _$StudentToStoreDbModel {
  const factory StudentToStoreDbModel({
    String? localId,
    required int id,
    required String name,
    required int age,
  }) = _Student;

  factory StudentToStoreDbModel.fromJson(Map<String, dynamic> json) =>
      _$StudentToStoreDbModelFromJson(json);
}
