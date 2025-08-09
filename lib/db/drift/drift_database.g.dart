// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drift_database.dart';

// ignore_for_file: type=lint
class $StudentDriftDBModelTable extends StudentDriftDBModel
    with TableInfo<$StudentDriftDBModelTable, StudentDriftDBModelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentDriftDBModelTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _oldMeta = const VerificationMeta('old');
  @override
  late final GeneratedColumn<int> old = GeneratedColumn<int>(
    'old',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, old];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_drift_d_b_model';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentDriftDBModelData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('old')) {
      context.handle(
        _oldMeta,
        old.isAcceptableOrUnknown(data['old']!, _oldMeta),
      );
    } else if (isInserting) {
      context.missing(_oldMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentDriftDBModelData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentDriftDBModelData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      old:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}old'],
          )!,
    );
  }

  @override
  $StudentDriftDBModelTable createAlias(String alias) {
    return $StudentDriftDBModelTable(attachedDatabase, alias);
  }
}

class StudentDriftDBModelData extends DataClass
    implements Insertable<StudentDriftDBModelData> {
  final int id;
  final String name;
  final int old;
  const StudentDriftDBModelData({
    required this.id,
    required this.name,
    required this.old,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['old'] = Variable<int>(old);
    return map;
  }

  StudentDriftDBModelCompanion toCompanion(bool nullToAbsent) {
    return StudentDriftDBModelCompanion(
      id: Value(id),
      name: Value(name),
      old: Value(old),
    );
  }

  factory StudentDriftDBModelData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentDriftDBModelData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      old: serializer.fromJson<int>(json['old']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'old': serializer.toJson<int>(old),
    };
  }

  StudentDriftDBModelData copyWith({int? id, String? name, int? old}) =>
      StudentDriftDBModelData(
        id: id ?? this.id,
        name: name ?? this.name,
        old: old ?? this.old,
      );
  StudentDriftDBModelData copyWithCompanion(StudentDriftDBModelCompanion data) {
    return StudentDriftDBModelData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      old: data.old.present ? data.old.value : this.old,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentDriftDBModelData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('old: $old')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, old);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentDriftDBModelData &&
          other.id == this.id &&
          other.name == this.name &&
          other.old == this.old);
}

class StudentDriftDBModelCompanion
    extends UpdateCompanion<StudentDriftDBModelData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> old;
  const StudentDriftDBModelCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.old = const Value.absent(),
  });
  StudentDriftDBModelCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int old,
  }) : name = Value(name),
       old = Value(old);
  static Insertable<StudentDriftDBModelData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? old,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (old != null) 'old': old,
    });
  }

  StudentDriftDBModelCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? old,
  }) {
    return StudentDriftDBModelCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      old: old ?? this.old,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (old.present) {
      map['old'] = Variable<int>(old.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentDriftDBModelCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('old: $old')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDriftDatabase extends GeneratedDatabase {
  _$AppDriftDatabase(QueryExecutor e) : super(e);
  $AppDriftDatabaseManager get managers => $AppDriftDatabaseManager(this);
  late final $StudentDriftDBModelTable studentDriftDBModel =
      $StudentDriftDBModelTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [studentDriftDBModel];
}

typedef $$StudentDriftDBModelTableCreateCompanionBuilder =
    StudentDriftDBModelCompanion Function({
      Value<int> id,
      required String name,
      required int old,
    });
typedef $$StudentDriftDBModelTableUpdateCompanionBuilder =
    StudentDriftDBModelCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> old,
    });

class $$StudentDriftDBModelTableFilterComposer
    extends Composer<_$AppDriftDatabase, $StudentDriftDBModelTable> {
  $$StudentDriftDBModelTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get old => $composableBuilder(
    column: $table.old,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StudentDriftDBModelTableOrderingComposer
    extends Composer<_$AppDriftDatabase, $StudentDriftDBModelTable> {
  $$StudentDriftDBModelTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get old => $composableBuilder(
    column: $table.old,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudentDriftDBModelTableAnnotationComposer
    extends Composer<_$AppDriftDatabase, $StudentDriftDBModelTable> {
  $$StudentDriftDBModelTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get old =>
      $composableBuilder(column: $table.old, builder: (column) => column);
}

class $$StudentDriftDBModelTableTableManager
    extends
        RootTableManager<
          _$AppDriftDatabase,
          $StudentDriftDBModelTable,
          StudentDriftDBModelData,
          $$StudentDriftDBModelTableFilterComposer,
          $$StudentDriftDBModelTableOrderingComposer,
          $$StudentDriftDBModelTableAnnotationComposer,
          $$StudentDriftDBModelTableCreateCompanionBuilder,
          $$StudentDriftDBModelTableUpdateCompanionBuilder,
          (
            StudentDriftDBModelData,
            BaseReferences<
              _$AppDriftDatabase,
              $StudentDriftDBModelTable,
              StudentDriftDBModelData
            >,
          ),
          StudentDriftDBModelData,
          PrefetchHooks Function()
        > {
  $$StudentDriftDBModelTableTableManager(
    _$AppDriftDatabase db,
    $StudentDriftDBModelTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$StudentDriftDBModelTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$StudentDriftDBModelTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$StudentDriftDBModelTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> old = const Value.absent(),
              }) => StudentDriftDBModelCompanion(id: id, name: name, old: old),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int old,
              }) => StudentDriftDBModelCompanion.insert(
                id: id,
                name: name,
                old: old,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StudentDriftDBModelTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDriftDatabase,
      $StudentDriftDBModelTable,
      StudentDriftDBModelData,
      $$StudentDriftDBModelTableFilterComposer,
      $$StudentDriftDBModelTableOrderingComposer,
      $$StudentDriftDBModelTableAnnotationComposer,
      $$StudentDriftDBModelTableCreateCompanionBuilder,
      $$StudentDriftDBModelTableUpdateCompanionBuilder,
      (
        StudentDriftDBModelData,
        BaseReferences<
          _$AppDriftDatabase,
          $StudentDriftDBModelTable,
          StudentDriftDBModelData
        >,
      ),
      StudentDriftDBModelData,
      PrefetchHooks Function()
    >;

class $AppDriftDatabaseManager {
  final _$AppDriftDatabase _db;
  $AppDriftDatabaseManager(this._db);
  $$StudentDriftDBModelTableTableManager get studentDriftDBModel =>
      $$StudentDriftDBModelTableTableManager(_db, _db.studentDriftDBModel);
}
