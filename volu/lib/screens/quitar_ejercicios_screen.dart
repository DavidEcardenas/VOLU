import 'package:drift/drift.dart' show OrderingTerm, innerJoin, TypedResult;
import 'package:material_ui/material_ui.dart';
import '../database/database.dart';
import '../main.dart';
import '../widgets/catalogo/exercise_card.dart';

class QuitarEjerciciosScreen extends StatefulWidget {
  final String diaSeleccionado;
  final int routineDayId;

  const QuitarEjerciciosScreen({
    super.key,
    required this.diaSeleccionado,
    required this.routineDayId,
  });

  @override
  State<QuitarEjerciciosScreen> createState() => _QuitarEjerciciosScreenState();
}

class _QuitarEjerciciosScreenState extends State<QuitarEjerciciosScreen> {
  // Mapa: routineExerciseId -> exerciseId (o datos para mostrar)
  final Set<int> _seleccionados = {};
  Stream<List<TypedResult>>? _stream;

  @override
  void initState() {
    super.initState();
    _stream = (database.select(database.routineExercises).join([
      innerJoin(
        database.exercises,
        database.exercises.id.equalsExp(database.routineExercises.exerciseId),
      ),
    ])
          ..where(database.routineExercises.routineDayId.equals(widget.routineDayId))
          ..orderBy([OrderingTerm(expression: database.routineExercises.sortOrder)]))
        .watch();
  }

  Future<void> _quitarSeleccionados() async {
    if (_seleccionados.isEmpty) return;

    await database.batch((b) {
      b.deleteWhere(
        database.routineExercises,
        (t) => t.id.isIn(_seleccionados),
      );
    });

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00796B);
    const Color borderColor = Color(0xFFE0E0E0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              border: Border.all(color: borderColor),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.arrow_back, size: 20, color: Color(0xFF1565C0)),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Quitar ejercicios',
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F)),
                            ),
                            Text(
                              'Rutina · ${widget.diaSeleccionado}',
                              style: TextStyle(fontSize: 14, color: primaryGreen, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // LISTA DE EJERCICIOS ASIGNADOS
                    StreamBuilder<List<TypedResult>>(
                      stream: _stream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        final rows = snapshot.data ?? [];
                        if (rows.isEmpty) {
                          return const Center(
                            child: Text(
                              'Este día no tiene ejercicios para quitar',
                              style: TextStyle(color: Colors.grey),
                            ),
                          );
                        }
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: rows.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final row = rows[index];
                            final exercise = row.readTable(database.exercises);
                            final routineExercise = row.readTable(database.routineExercises);
                            // Por defecto marcamos todos los seleccionados
                            final isSelected = !_seleccionados.contains(routineExercise.id)
                                ? false
                                : true;
                            // En realidad, como queremos que empiecen seleccionados,
                            // mejor usamos un Set de "deseleccionados" o inicializamos después.
                            return _buildItem(exercise, routineExercise);
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            // BOTÓN INFERIOR
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: borderColor, width: 1)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Seleccionados para quitar', style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFFFFEBEE), borderRadius: BorderRadius.circular(12)),
                        child: Text('${_seleccionados.length}', style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _seleccionados.isEmpty ? null : _quitarSeleccionados,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        disabledBackgroundColor: const Color(0xFFE0E0E0),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(
                        'Quitar seleccionados',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _seleccionados.isEmpty ? Colors.grey.shade600 : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(Exercise exercise, RoutineExercise routineExercise) {
    final isSelected = _seleccionados.contains(routineExercise.id);
    return ExerciseCard(
      title: exercise.name,
      subtitle: '${exercise.variantCount} variantes · ${exercise.level}',
      isSelected: isSelected,
      showCheckbox: true,
      onTap: () {
        setState(() {
          if (isSelected) {
            _seleccionados.remove(routineExercise.id);
          } else {
            _seleccionados.add(routineExercise.id);
          }
        });
      },
    );
  }
}