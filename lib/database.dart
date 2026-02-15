import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class Recipe extends Table {
  late final id = integer().autoIncrement()();
  late final name = text()();
}

class RecipeSection extends Table {
  late final id = integer().autoIncrement()();
  late final recipe = integer().references(Recipe, #id)();
  late final description = text().nullable()();
  late final timer = real().nullable()();
}

@lazySingleton
@DriftDatabase(tables: [Recipe, RecipeSection])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @factoryMethod
  factory AppDatabase.instance() => AppDatabase();

  @override
  int get schemaVersion => 1;

  SimpleSelectStatement<$RecipeTable, RecipeData> getRecipe(int id) =>
      select(recipe)..where((r) => r.id.equals(id));

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'frenchpress',
      native: const DriftNativeOptions(
        // By default, `driftDatabase` from `package:drift_flutter` stores the
        // database files in `getApplicationDocumentsDirectory()`.
        databaseDirectory: getApplicationSupportDirectory,
      ),
      // If you need web support, see https://drift.simonbinder.eu/platforms/web/
    );
  }
}
