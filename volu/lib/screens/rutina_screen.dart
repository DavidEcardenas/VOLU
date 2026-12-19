import 'package:drift/drift.dart' show OrderingTerm, innerJoin, TypedResult;
import 'package:material_ui/material_ui.dart';
import '../database/database.dart';
import '../main.dart';
import '../widgets/rutina/dia_card.dart';
import 'agregar_ejercicios_screen.dart';
import 'quitar_ejercicios_screen.dart';

class RutinaScreen extends StatefulWidget {
  const RutinaScreen({super.key});

  @override
  State<RutinaScreen> createState() => _RutinaScreenState();
}

class _RutinaScreenState extends State<RutinaScreen> {
  Stream<List<RoutineDay>>? _daysStream;

  @override
  void initState() {
    super.initState();
    _daysStream = (database.select(database.routineDays)
          ..orderBy([(t) => OrderingTerm(expression: t.dayOfWeek)]))
        .watch();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00796B);
    const Color borderColor = Color(0xFFE0E0E0);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Rutina',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F)),
              ),
              const SizedBox(height: 5),
              const Text(
                'Programa Semanal',
                style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: StreamBuilder<List<RoutineDay>>(
                  stream: _daysStream,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final days = snapshot.data ?? [];
                    if (days.isEmpty) {
                      return const Center(child: Text('No hay días cargados'));
                    }
                    return ListView.builder(
                      itemCount: days.length,
                      itemBuilder: (context, index) {
                        final day = days[index];
                        return _buildDiaConEjercicios(day, primaryGreen, borderColor);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDiaConEjercicios(RoutineDay day, Color primaryGreen, Color borderColor) {
    final exercisesStream = (database.select(database.routineExercises).join([
      innerJoin(
        database.exercises,
        database.exercises.id.equalsExp(database.routineExercises.exerciseId),
      ),
    ])
          ..where(database.routineExercises.routineDayId.equals(day.id))
          ..orderBy([OrderingTerm(expression: database.routineExercises.sortOrder)]))
        .watch();

    return StreamBuilder<List<TypedResult>>(
      stream: exercisesStream,
      builder: (context, snapshot) {
        final rows = snapshot.data ?? [];
        final ejercicios = rows.map((row) => row.readTable(database.exercises).name).toList();

        return DiaCard(
          dia: day.name,
          ejercicios: ejercicios,
          primaryGreen: primaryGreen,
          borderColor: borderColor,
          onAgregar: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => AgregarEjerciciosScreen(
                  diaSeleccionado: day.name,
                  routineDayId: day.id,
                ),
              ),
            );
          },
          onQuitar: ejercicios.isEmpty
              ? null
              : () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => QuitarEjerciciosScreen(
                        diaSeleccionado: day.name,
                        routineDayId: day.id,
                      ),
                    ),
                  );
                },
        );
      },
    );
  }
}