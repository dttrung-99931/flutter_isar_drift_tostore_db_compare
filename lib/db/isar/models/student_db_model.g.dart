// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_db_model.dart';

// **************************************************************************
// _IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, invalid_use_of_protected_member, lines_longer_than_80_chars, constant_identifier_names, avoid_js_rounded_ints, no_leading_underscores_for_local_identifiers, require_trailing_commas, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_in_if_null_operators, library_private_types_in_public_api, prefer_const_constructors
// ignore_for_file: type=lint

extension GetStudentDBModelCollection on Isar {
  IsarCollection<String, StudentDBModel> get studentDBModels =>
      this.collection();
}

const StudentDBModelSchema = IsarGeneratedSchema(
  schema: IsarSchema(
    name: 'StudentDBModel',
    idName: 'id',
    embedded: false,
    properties: [
      IsarPropertySchema(name: 'id', type: IsarType.string),
      IsarPropertySchema(name: 'name', type: IsarType.string),
      IsarPropertySchema(name: 'old', type: IsarType.long),
    ],
    indexes: [],
  ),
  converter: IsarObjectConverter<String, StudentDBModel>(
    serialize: serializeStudentDBModel,
    deserialize: deserializeStudentDBModel,
    deserializeProperty: deserializeStudentDBModelProp,
  ),
  embeddedSchemas: [],
);

@isarProtected
int serializeStudentDBModel(IsarWriter writer, StudentDBModel object) {
  IsarCore.writeString(writer, 1, object.id);
  {
    final value = object.name;
    if (value == null) {
      IsarCore.writeNull(writer, 2);
    } else {
      IsarCore.writeString(writer, 2, value);
    }
  }
  IsarCore.writeLong(writer, 3, object.old ?? -9223372036854775808);
  return Isar.fastHash(object.id);
}

@isarProtected
StudentDBModel deserializeStudentDBModel(IsarReader reader) {
  final String _id;
  _id = IsarCore.readString(reader, 1) ?? '';
  final String? _name;
  _name = IsarCore.readString(reader, 2);
  final int? _old;
  {
    final value = IsarCore.readLong(reader, 3);
    if (value == -9223372036854775808) {
      _old = null;
    } else {
      _old = value;
    }
  }
  final object = StudentDBModel(id: _id, name: _name, old: _old);
  return object;
}

@isarProtected
dynamic deserializeStudentDBModelProp(IsarReader reader, int property) {
  switch (property) {
    case 1:
      return IsarCore.readString(reader, 1) ?? '';
    case 2:
      return IsarCore.readString(reader, 2);
    case 3:
      {
        final value = IsarCore.readLong(reader, 3);
        if (value == -9223372036854775808) {
          return null;
        } else {
          return value;
        }
      }
    default:
      throw ArgumentError('Unknown property: $property');
  }
}

sealed class _StudentDBModelUpdate {
  bool call({required String id, String? name, int? old});
}

class _StudentDBModelUpdateImpl implements _StudentDBModelUpdate {
  const _StudentDBModelUpdateImpl(this.collection);

  final IsarCollection<String, StudentDBModel> collection;

  @override
  bool call({required String id, Object? name = ignore, Object? old = ignore}) {
    return collection.updateProperties(
          [id],
          {
            if (name != ignore) 2: name as String?,
            if (old != ignore) 3: old as int?,
          },
        ) >
        0;
  }
}

sealed class _StudentDBModelUpdateAll {
  int call({required List<String> id, String? name, int? old});
}

class _StudentDBModelUpdateAllImpl implements _StudentDBModelUpdateAll {
  const _StudentDBModelUpdateAllImpl(this.collection);

  final IsarCollection<String, StudentDBModel> collection;

  @override
  int call({
    required List<String> id,
    Object? name = ignore,
    Object? old = ignore,
  }) {
    return collection.updateProperties(id, {
      if (name != ignore) 2: name as String?,
      if (old != ignore) 3: old as int?,
    });
  }
}

extension StudentDBModelUpdate on IsarCollection<String, StudentDBModel> {
  _StudentDBModelUpdate get update => _StudentDBModelUpdateImpl(this);

  _StudentDBModelUpdateAll get updateAll => _StudentDBModelUpdateAllImpl(this);
}

sealed class _StudentDBModelQueryUpdate {
  int call({String? name, int? old});
}

class _StudentDBModelQueryUpdateImpl implements _StudentDBModelQueryUpdate {
  const _StudentDBModelQueryUpdateImpl(this.query, {this.limit});

  final IsarQuery<StudentDBModel> query;
  final int? limit;

  @override
  int call({Object? name = ignore, Object? old = ignore}) {
    return query.updateProperties(limit: limit, {
      if (name != ignore) 2: name as String?,
      if (old != ignore) 3: old as int?,
    });
  }
}

extension StudentDBModelQueryUpdate on IsarQuery<StudentDBModel> {
  _StudentDBModelQueryUpdate get updateFirst =>
      _StudentDBModelQueryUpdateImpl(this, limit: 1);

  _StudentDBModelQueryUpdate get updateAll =>
      _StudentDBModelQueryUpdateImpl(this);
}

class _StudentDBModelQueryBuilderUpdateImpl
    implements _StudentDBModelQueryUpdate {
  const _StudentDBModelQueryBuilderUpdateImpl(this.query, {this.limit});

  final QueryBuilder<StudentDBModel, StudentDBModel, QOperations> query;
  final int? limit;

  @override
  int call({Object? name = ignore, Object? old = ignore}) {
    final q = query.build();
    try {
      return q.updateProperties(limit: limit, {
        if (name != ignore) 2: name as String?,
        if (old != ignore) 3: old as int?,
      });
    } finally {
      q.close();
    }
  }
}

extension StudentDBModelQueryBuilderUpdate
    on QueryBuilder<StudentDBModel, StudentDBModel, QOperations> {
  _StudentDBModelQueryUpdate get updateFirst =>
      _StudentDBModelQueryBuilderUpdateImpl(this, limit: 1);

  _StudentDBModelQueryUpdate get updateAll =>
      _StudentDBModelQueryBuilderUpdateImpl(this);
}

extension StudentDBModelQueryFilter
    on QueryBuilder<StudentDBModel, StudentDBModel, QFilterCondition> {
  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition> idEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EqualCondition(property: 1, value: value, caseSensitive: caseSensitive),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idGreaterThan(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idGreaterThanOrEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterOrEqualCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idLessThan(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessCondition(property: 1, value: value, caseSensitive: caseSensitive),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idLessThanOrEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessOrEqualCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition> idBetween(
    String lower,
    String upper, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        BetweenCondition(
          property: 1,
          lower: lower,
          upper: upper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        StartsWithCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EndsWithCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        ContainsCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition> idMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        MatchesCondition(
          property: 1,
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const EqualCondition(property: 1, value: ''),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const GreaterCondition(property: 1, value: ''),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const IsNullCondition(property: 2));
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameIsNotNull() {
    return QueryBuilder.apply(not(), (query) {
      return query.addFilterCondition(const IsNullCondition(property: 2));
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EqualCondition(property: 2, value: value, caseSensitive: caseSensitive),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameGreaterThan(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterCondition(
          property: 2,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameGreaterThanOrEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterOrEqualCondition(
          property: 2,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameLessThan(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessCondition(property: 2, value: value, caseSensitive: caseSensitive),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameLessThanOrEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessOrEqualCondition(
          property: 2,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameBetween(String? lower, String? upper, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        BetweenCondition(
          property: 2,
          lower: lower,
          upper: upper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        StartsWithCondition(
          property: 2,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EndsWithCondition(
          property: 2,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        ContainsCondition(
          property: 2,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        MatchesCondition(
          property: 2,
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const EqualCondition(property: 2, value: ''),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const GreaterCondition(property: 2, value: ''),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const IsNullCondition(property: 3));
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldIsNotNull() {
    return QueryBuilder.apply(not(), (query) {
      return query.addFilterCondition(const IsNullCondition(property: 3));
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EqualCondition(property: 3, value: value),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldGreaterThan(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterCondition(property: 3, value: value),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldGreaterThanOrEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterOrEqualCondition(property: 3, value: value),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldLessThan(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(LessCondition(property: 3, value: value));
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldLessThanOrEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessOrEqualCondition(property: 3, value: value),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldBetween(int? lower, int? upper) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        BetweenCondition(property: 3, lower: lower, upper: upper),
      );
    });
  }
}

extension StudentDBModelQueryObject
    on QueryBuilder<StudentDBModel, StudentDBModel, QFilterCondition> {}

extension StudentDBModelQuerySortBy
    on QueryBuilder<StudentDBModel, StudentDBModel, QSortBy> {
  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(1, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortByIdDesc({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(1, sort: Sort.desc, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(2, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortByNameDesc({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(2, sort: Sort.desc, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortByOld() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(3);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortByOldDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(3, sort: Sort.desc);
    });
  }
}

extension StudentDBModelQuerySortThenBy
    on QueryBuilder<StudentDBModel, StudentDBModel, QSortThenBy> {
  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(1, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByIdDesc({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(1, sort: Sort.desc, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(2, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByNameDesc({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(2, sort: Sort.desc, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByOld() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(3);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByOldDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(3, sort: Sort.desc);
    });
  }
}

extension StudentDBModelQueryWhereDistinct
    on QueryBuilder<StudentDBModel, StudentDBModel, QDistinct> {
  QueryBuilder<StudentDBModel, StudentDBModel, QAfterDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(2, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterDistinct> distinctByOld() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(3);
    });
  }
}

extension StudentDBModelQueryProperty1
    on QueryBuilder<StudentDBModel, StudentDBModel, QProperty> {
  QueryBuilder<StudentDBModel, String, QAfterProperty> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(1);
    });
  }

  QueryBuilder<StudentDBModel, String?, QAfterProperty> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(2);
    });
  }

  QueryBuilder<StudentDBModel, int?, QAfterProperty> oldProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(3);
    });
  }
}

extension StudentDBModelQueryProperty2<R>
    on QueryBuilder<StudentDBModel, R, QAfterProperty> {
  QueryBuilder<StudentDBModel, (R, String), QAfterProperty> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(1);
    });
  }

  QueryBuilder<StudentDBModel, (R, String?), QAfterProperty> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(2);
    });
  }

  QueryBuilder<StudentDBModel, (R, int?), QAfterProperty> oldProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(3);
    });
  }
}

extension StudentDBModelQueryProperty3<R1, R2>
    on QueryBuilder<StudentDBModel, (R1, R2), QAfterProperty> {
  QueryBuilder<StudentDBModel, (R1, R2, String), QOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(1);
    });
  }

  QueryBuilder<StudentDBModel, (R1, R2, String?), QOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(2);
    });
  }

  QueryBuilder<StudentDBModel, (R1, R2, int?), QOperations> oldProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(3);
    });
  }
}
