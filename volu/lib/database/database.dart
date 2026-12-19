import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'seed_exercises.dart';

part 'database.g.dart';

// 1. Catálogo de ejercicios
class Exercises extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get muscleGroup => text()();
  TextColumn get level => text()();
  TextColumn get description => text().nullable()();
  TextColumn get videoUrl => text().nullable()();
  TextColumn get equipment => text().nullable()();
  TextColumn get primaryMuscle => text().nullable()();
  IntColumn get variantCount => integer().withDefault(const Constant(0))();
  TextColumn get steps => text().nullable()();
  TextColumn get variants => text().nullable()();
}

// 2. Días de la semana
class RoutineDays extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get dayOfWeek => integer()();
  TextColumn get name => text()();
}

// 3. Ejercicios asignados a cada día
class RoutineExercises extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get routineDayId =>
      integer().references(RoutineDays, #id, onDelete: KeyAction.cascade)();
  IntColumn get exerciseId =>
      integer().references(Exercises, #id, onDelete: KeyAction.cascade)();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  List<Set<Column>> get uniqueKeys => [
        {routineDayId, exerciseId},
      ];
}

// 4. Registros de series
class WorkoutSets extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get exerciseId => integer().references(Exercises, #id)();
  IntColumn get routineDayId =>
      integer().nullable().references(RoutineDays, #id)();
  IntColumn get setNumber => integer()();
  RealColumn get weight => real().withDefault(const Constant(0))();
  IntColumn get reps => integer().withDefault(const Constant(0))();
  DateTimeColumn get recordedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(
    tables: [Exercises, RoutineDays, RoutineExercises, WorkoutSets])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'volu_db',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }

  Future<void> seedIfEmpty() async {
    final daysCount = await (select(routineDays)..limit(1)).get();
    if (daysCount.isEmpty) {
      await batch((b) {
        b.insertAll(routineDays, [
          RoutineDaysCompanion.insert(dayOfWeek: 1, name: 'Lunes'),
          RoutineDaysCompanion.insert(dayOfWeek: 2, name: 'Martes'),
          RoutineDaysCompanion.insert(dayOfWeek: 3, name: 'Miércoles'),
          RoutineDaysCompanion.insert(dayOfWeek: 4, name: 'Jueves'),
          RoutineDaysCompanion.insert(dayOfWeek: 5, name: 'Viernes'),
          RoutineDaysCompanion.insert(dayOfWeek: 6, name: 'Sábado'),
          RoutineDaysCompanion.insert(dayOfWeek: 7, name: 'Domingo'),
        ]);
      });
    }

    final exercisesCount = await (select(exercises)..limit(1)).get();
    if (exercisesCount.isEmpty) {
      await batch((b) {
        b.insertAll(exercises, seedExercises);
      });
    }
  }
}