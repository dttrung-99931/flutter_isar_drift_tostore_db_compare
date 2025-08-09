// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_db_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

/// Web-safe hash function that generates consistent IDs across platforms
/// without using large integer literals that break JavaScript compilation
int _webSafeHash(String input, [int seed = 0]) {
  // Use a simple but effective hash algorithm that works on all platforms
  // This is based on the djb2 algorithm but modified to stay within safe integer range
  var hash = 5381 + seed;
  for (var i = 0; i < input.length; i++) {
    hash = ((hash << 5) + hash + input.codeUnitAt(i)) & 0x7FFFFFFF;
  }
  return hash;
}

extension GetStudentDBModelCollection on Isar {
  IsarCollection<StudentDBModel> get studentDBModels => this.collection();
}

final StudentDBModelSchema = CollectionSchema(
  name: r'StudentDBModel',
  idGenerator: () => _webSafeHash(r'StudentDBModel'),
  properties: {
    r'name': PropertySchema(id: 0, name: r'name', type: IsarType.string),
    r'old': PropertySchema(id: 1, name: r'old', type: IsarType.long),
  },

  estimateSize: _studentDBModelEstimateSize,
  serialize: _studentDBModelSerialize,
  deserialize: _studentDBModelDeserialize,
  deserializeProp: _studentDBModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _studentDBModelGetId,
  getLinks: _studentDBModelGetLinks,
  attach: _studentDBModelAttach,
  version: '3.2.0-dev.1',
);

int _studentDBModelEstimateSize(
  StudentDBModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.name.length * 3;
  return bytesCount;
}

void _studentDBModelSerialize(
  StudentDBModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.name);
  writer.writeLong(offsets[1], object.old);
}

StudentDBModel _studentDBModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StudentDBModel();
  object.id = id;
  object.name = reader.readString(offsets[0]);
  object.old = reader.readLong(offsets[1]);
  return object;
}

P _studentDBModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _studentDBModelGetId(StudentDBModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _studentDBModelGetLinks(StudentDBModel object) {
  return [];
}

void _studentDBModelAttach(
  IsarCollection<dynamic> col,
  Id id,
  StudentDBModel object,
) {
  object.id = id;
}

extension StudentDBModelQueryWhereSort
    on QueryBuilder<StudentDBModel, StudentDBModel, QWhere> {
  QueryBuilder<StudentDBModel, StudentDBModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension StudentDBModelQueryWhere
    on QueryBuilder<StudentDBModel, StudentDBModel, QWhereClause> {
  QueryBuilder<StudentDBModel, StudentDBModel, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension StudentDBModelQueryFilter
    on QueryBuilder<StudentDBModel, StudentDBModel, QFilterCondition> {
  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'name',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'name',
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
        FilterCondition.endsWith(
          property: r'name',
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
        FilterCondition.contains(
          property: r'name',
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
        FilterCondition.matches(
          property: r'name',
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
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'old', value: value),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'old',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'old',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterFilterCondition>
  oldBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'old',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension StudentDBModelQueryObject
    on QueryBuilder<StudentDBModel, StudentDBModel, QFilterCondition> {}

extension StudentDBModelQueryLinks
    on QueryBuilder<StudentDBModel, StudentDBModel, QFilterCondition> {}

extension StudentDBModelQuerySortBy
    on QueryBuilder<StudentDBModel, StudentDBModel, QSortBy> {
  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortByOld() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'old', Sort.asc);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> sortByOldDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'old', Sort.desc);
    });
  }
}

extension StudentDBModelQuerySortThenBy
    on QueryBuilder<StudentDBModel, StudentDBModel, QSortThenBy> {
  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByOld() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'old', Sort.asc);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QAfterSortBy> thenByOldDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'old', Sort.desc);
    });
  }
}

extension StudentDBModelQueryWhereDistinct
    on QueryBuilder<StudentDBModel, StudentDBModel, QDistinct> {
  QueryBuilder<StudentDBModel, StudentDBModel, QDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StudentDBModel, StudentDBModel, QDistinct> distinctByOld() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'old');
    });
  }
}

extension StudentDBModelQueryProperty
    on QueryBuilder<StudentDBModel, StudentDBModel, QQueryProperty> {
  QueryBuilder<StudentDBModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<StudentDBModel, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<StudentDBModel, int, QQueryOperations> oldProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'old');
    });
  }
}
