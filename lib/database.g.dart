// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $RecipeTable extends Recipe with TableInfo<$RecipeTable, RecipeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeTable(this.attachedDatabase, [this._alias]);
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
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeData> instance, {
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $RecipeTable createAlias(String alias) {
    return $RecipeTable(attachedDatabase, alias);
  }
}

class RecipeData extends DataClass implements Insertable<RecipeData> {
  final int id;
  final String name;
  const RecipeData({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  RecipeCompanion toCompanion(bool nullToAbsent) {
    return RecipeCompanion(id: Value(id), name: Value(name));
  }

  factory RecipeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  RecipeData copyWith({int? id, String? name}) =>
      RecipeData(id: id ?? this.id, name: name ?? this.name);
  RecipeData copyWithCompanion(RecipeCompanion data) {
    return RecipeData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeData(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeData && other.id == this.id && other.name == this.name);
}

class RecipeCompanion extends UpdateCompanion<RecipeData> {
  final Value<int> id;
  final Value<String> name;
  const RecipeCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  RecipeCompanion.insert({this.id = const Value.absent(), required String name})
    : name = Value(name);
  static Insertable<RecipeData> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  RecipeCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return RecipeCompanion(id: id ?? this.id, name: name ?? this.name);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $RecipeSectionTable extends RecipeSection
    with TableInfo<$RecipeSectionTable, RecipeSectionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeSectionTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _recipeMeta = const VerificationMeta('recipe');
  @override
  late final GeneratedColumn<int> recipe = GeneratedColumn<int>(
    'recipe',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipe (id)',
    ),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timerMeta = const VerificationMeta('timer');
  @override
  late final GeneratedColumn<double> timer = GeneratedColumn<double>(
    'timer',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, recipe, description, timer];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_section';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeSectionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipe')) {
      context.handle(
        _recipeMeta,
        recipe.isAcceptableOrUnknown(data['recipe']!, _recipeMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('timer')) {
      context.handle(
        _timerMeta,
        timer.isAcceptableOrUnknown(data['timer']!, _timerMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeSectionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeSectionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      recipe: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recipe'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      timer: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}timer'],
      ),
    );
  }

  @override
  $RecipeSectionTable createAlias(String alias) {
    return $RecipeSectionTable(attachedDatabase, alias);
  }
}

class RecipeSectionData extends DataClass
    implements Insertable<RecipeSectionData> {
  final int id;
  final int recipe;
  final String? description;
  final double? timer;
  const RecipeSectionData({
    required this.id,
    required this.recipe,
    this.description,
    this.timer,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipe'] = Variable<int>(recipe);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || timer != null) {
      map['timer'] = Variable<double>(timer);
    }
    return map;
  }

  RecipeSectionCompanion toCompanion(bool nullToAbsent) {
    return RecipeSectionCompanion(
      id: Value(id),
      recipe: Value(recipe),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      timer: timer == null && nullToAbsent
          ? const Value.absent()
          : Value(timer),
    );
  }

  factory RecipeSectionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeSectionData(
      id: serializer.fromJson<int>(json['id']),
      recipe: serializer.fromJson<int>(json['recipe']),
      description: serializer.fromJson<String?>(json['description']),
      timer: serializer.fromJson<double?>(json['timer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipe': serializer.toJson<int>(recipe),
      'description': serializer.toJson<String?>(description),
      'timer': serializer.toJson<double?>(timer),
    };
  }

  RecipeSectionData copyWith({
    int? id,
    int? recipe,
    Value<String?> description = const Value.absent(),
    Value<double?> timer = const Value.absent(),
  }) => RecipeSectionData(
    id: id ?? this.id,
    recipe: recipe ?? this.recipe,
    description: description.present ? description.value : this.description,
    timer: timer.present ? timer.value : this.timer,
  );
  RecipeSectionData copyWithCompanion(RecipeSectionCompanion data) {
    return RecipeSectionData(
      id: data.id.present ? data.id.value : this.id,
      recipe: data.recipe.present ? data.recipe.value : this.recipe,
      description: data.description.present
          ? data.description.value
          : this.description,
      timer: data.timer.present ? data.timer.value : this.timer,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeSectionData(')
          ..write('id: $id, ')
          ..write('recipe: $recipe, ')
          ..write('description: $description, ')
          ..write('timer: $timer')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recipe, description, timer);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeSectionData &&
          other.id == this.id &&
          other.recipe == this.recipe &&
          other.description == this.description &&
          other.timer == this.timer);
}

class RecipeSectionCompanion extends UpdateCompanion<RecipeSectionData> {
  final Value<int> id;
  final Value<int> recipe;
  final Value<String?> description;
  final Value<double?> timer;
  const RecipeSectionCompanion({
    this.id = const Value.absent(),
    this.recipe = const Value.absent(),
    this.description = const Value.absent(),
    this.timer = const Value.absent(),
  });
  RecipeSectionCompanion.insert({
    this.id = const Value.absent(),
    required int recipe,
    this.description = const Value.absent(),
    this.timer = const Value.absent(),
  }) : recipe = Value(recipe);
  static Insertable<RecipeSectionData> custom({
    Expression<int>? id,
    Expression<int>? recipe,
    Expression<String>? description,
    Expression<double>? timer,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipe != null) 'recipe': recipe,
      if (description != null) 'description': description,
      if (timer != null) 'timer': timer,
    });
  }

  RecipeSectionCompanion copyWith({
    Value<int>? id,
    Value<int>? recipe,
    Value<String?>? description,
    Value<double?>? timer,
  }) {
    return RecipeSectionCompanion(
      id: id ?? this.id,
      recipe: recipe ?? this.recipe,
      description: description ?? this.description,
      timer: timer ?? this.timer,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipe.present) {
      map['recipe'] = Variable<int>(recipe.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (timer.present) {
      map['timer'] = Variable<double>(timer.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeSectionCompanion(')
          ..write('id: $id, ')
          ..write('recipe: $recipe, ')
          ..write('description: $description, ')
          ..write('timer: $timer')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RecipeTable recipe = $RecipeTable(this);
  late final $RecipeSectionTable recipeSection = $RecipeSectionTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [recipe, recipeSection];
}

typedef $$RecipeTableCreateCompanionBuilder =
    RecipeCompanion Function({Value<int> id, required String name});
typedef $$RecipeTableUpdateCompanionBuilder =
    RecipeCompanion Function({Value<int> id, Value<String> name});

final class $$RecipeTableReferences
    extends BaseReferences<_$AppDatabase, $RecipeTable, RecipeData> {
  $$RecipeTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RecipeSectionTable, List<RecipeSectionData>>
  _recipeSectionRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recipeSection,
    aliasName: $_aliasNameGenerator(db.recipe.id, db.recipeSection.recipe),
  );

  $$RecipeSectionTableProcessedTableManager get recipeSectionRefs {
    final manager = $$RecipeSectionTableTableManager(
      $_db,
      $_db.recipeSection,
    ).filter((f) => f.recipe.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recipeSectionRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecipeTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeTable> {
  $$RecipeTableFilterComposer({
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

  Expression<bool> recipeSectionRefs(
    Expression<bool> Function($$RecipeSectionTableFilterComposer f) f,
  ) {
    final $$RecipeSectionTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeSection,
      getReferencedColumn: (t) => t.recipe,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeSectionTableFilterComposer(
            $db: $db,
            $table: $db.recipeSection,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipeTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeTable> {
  $$RecipeTableOrderingComposer({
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
}

class $$RecipeTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeTable> {
  $$RecipeTableAnnotationComposer({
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

  Expression<T> recipeSectionRefs<T extends Object>(
    Expression<T> Function($$RecipeSectionTableAnnotationComposer a) f,
  ) {
    final $$RecipeSectionTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeSection,
      getReferencedColumn: (t) => t.recipe,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeSectionTableAnnotationComposer(
            $db: $db,
            $table: $db.recipeSection,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipeTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeTable,
          RecipeData,
          $$RecipeTableFilterComposer,
          $$RecipeTableOrderingComposer,
          $$RecipeTableAnnotationComposer,
          $$RecipeTableCreateCompanionBuilder,
          $$RecipeTableUpdateCompanionBuilder,
          (RecipeData, $$RecipeTableReferences),
          RecipeData,
          PrefetchHooks Function({bool recipeSectionRefs})
        > {
  $$RecipeTableTableManager(_$AppDatabase db, $RecipeTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => RecipeCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  RecipeCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$RecipeTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({recipeSectionRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (recipeSectionRefs) db.recipeSection,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (recipeSectionRefs)
                    await $_getPrefetchedData<
                      RecipeData,
                      $RecipeTable,
                      RecipeSectionData
                    >(
                      currentTable: table,
                      referencedTable: $$RecipeTableReferences
                          ._recipeSectionRefsTable(db),
                      managerFromTypedResult: (p0) => $$RecipeTableReferences(
                        db,
                        table,
                        p0,
                      ).recipeSectionRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.recipe == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RecipeTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeTable,
      RecipeData,
      $$RecipeTableFilterComposer,
      $$RecipeTableOrderingComposer,
      $$RecipeTableAnnotationComposer,
      $$RecipeTableCreateCompanionBuilder,
      $$RecipeTableUpdateCompanionBuilder,
      (RecipeData, $$RecipeTableReferences),
      RecipeData,
      PrefetchHooks Function({bool recipeSectionRefs})
    >;
typedef $$RecipeSectionTableCreateCompanionBuilder =
    RecipeSectionCompanion Function({
      Value<int> id,
      required int recipe,
      Value<String?> description,
      Value<double?> timer,
    });
typedef $$RecipeSectionTableUpdateCompanionBuilder =
    RecipeSectionCompanion Function({
      Value<int> id,
      Value<int> recipe,
      Value<String?> description,
      Value<double?> timer,
    });

final class $$RecipeSectionTableReferences
    extends
        BaseReferences<_$AppDatabase, $RecipeSectionTable, RecipeSectionData> {
  $$RecipeSectionTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecipeTable _recipeTable(_$AppDatabase db) => db.recipe.createAlias(
    $_aliasNameGenerator(db.recipeSection.recipe, db.recipe.id),
  );

  $$RecipeTableProcessedTableManager get recipe {
    final $_column = $_itemColumn<int>('recipe')!;

    final manager = $$RecipeTableTableManager(
      $_db,
      $_db.recipe,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecipeSectionTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeSectionTable> {
  $$RecipeSectionTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get timer => $composableBuilder(
    column: $table.timer,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipeTableFilterComposer get recipe {
    final $$RecipeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipe,
      referencedTable: $db.recipe,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeTableFilterComposer(
            $db: $db,
            $table: $db.recipe,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeSectionTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeSectionTable> {
  $$RecipeSectionTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get timer => $composableBuilder(
    column: $table.timer,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipeTableOrderingComposer get recipe {
    final $$RecipeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipe,
      referencedTable: $db.recipe,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeTableOrderingComposer(
            $db: $db,
            $table: $db.recipe,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeSectionTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeSectionTable> {
  $$RecipeSectionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<double> get timer =>
      $composableBuilder(column: $table.timer, builder: (column) => column);

  $$RecipeTableAnnotationComposer get recipe {
    final $$RecipeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipe,
      referencedTable: $db.recipe,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeTableAnnotationComposer(
            $db: $db,
            $table: $db.recipe,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeSectionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeSectionTable,
          RecipeSectionData,
          $$RecipeSectionTableFilterComposer,
          $$RecipeSectionTableOrderingComposer,
          $$RecipeSectionTableAnnotationComposer,
          $$RecipeSectionTableCreateCompanionBuilder,
          $$RecipeSectionTableUpdateCompanionBuilder,
          (RecipeSectionData, $$RecipeSectionTableReferences),
          RecipeSectionData,
          PrefetchHooks Function({bool recipe})
        > {
  $$RecipeSectionTableTableManager(_$AppDatabase db, $RecipeSectionTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeSectionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeSectionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeSectionTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> recipe = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<double?> timer = const Value.absent(),
              }) => RecipeSectionCompanion(
                id: id,
                recipe: recipe,
                description: description,
                timer: timer,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int recipe,
                Value<String?> description = const Value.absent(),
                Value<double?> timer = const Value.absent(),
              }) => RecipeSectionCompanion.insert(
                id: id,
                recipe: recipe,
                description: description,
                timer: timer,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecipeSectionTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipe = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipe) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.recipe,
                                referencedTable: $$RecipeSectionTableReferences
                                    ._recipeTable(db),
                                referencedColumn: $$RecipeSectionTableReferences
                                    ._recipeTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecipeSectionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeSectionTable,
      RecipeSectionData,
      $$RecipeSectionTableFilterComposer,
      $$RecipeSectionTableOrderingComposer,
      $$RecipeSectionTableAnnotationComposer,
      $$RecipeSectionTableCreateCompanionBuilder,
      $$RecipeSectionTableUpdateCompanionBuilder,
      (RecipeSectionData, $$RecipeSectionTableReferences),
      RecipeSectionData,
      PrefetchHooks Function({bool recipe})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RecipeTableTableManager get recipe =>
      $$RecipeTableTableManager(_db, _db.recipe);
  $$RecipeSectionTableTableManager get recipeSection =>
      $$RecipeSectionTableTableManager(_db, _db.recipeSection);
}
