import 'package:drift/drift.dart' show Value, CustomExpression;
import 'package:material_ui/material_ui.dart';
import '../database/database.dart';
import '../main.dart';
import '../widgets/catalogo/filter_chip.dart';
import '../widgets/catalogo/exercise_card.dart';

class AgregarEjerciciosScreen extends StatefulWidget {
  final String diaSeleccionado;
  final int routineDayId;

  const AgregarEjerciciosScreen({
    super.key,
    required this.diaSeleccionado,
    required this.routineDayId,
  });

  @override
  State<AgregarEjerciciosScreen> createState() => _AgregarEjerciciosScreenState();
}

class _AgregarEjerciciosScreenState extends State<AgregarEjerciciosScreen> {
  final Set<int> _seleccionados = {};
  // IDs que ya están asignados a este día (para deshabilitarlos)
  final Set<int> _yaAsignados = {};

  String _filtroTexto = '';
  String _filtroGrupo = 'Todos';

  final List<String> _grupos = [
    'Todos',
    'Pecho',
    'Espalda',
    'Hombros',
    'Bíceps',
    'Tríceps',
    'Antebrazo',
    'Piernas',
    'Glúteos',
    'Pantorrillas',
    'Abdomen',
    'Cuerpo completo',
    'Cardio',
  ];

  Stream<List<Exercise>>? _exercisesStream;

  @override
  void initState() {
    super.initState();
    _loadExercises();
    _cargarYaAsignados();
  }

  Future<void> _cargarYaAsignados() async {
    final rows = await (database.select(database.routineExercises)
          ..where((t) => t.routineDayId.equals(widget.routineDayId)))
        .get();
    setState(() {
      _yaAsignados
        ..clear()
        ..addAll(rows.map((r) => r.exerciseId));
    });
  }

  void _loadExercises() {
    var query = database.select(database.exercises);

    if (_filtroGrupo != 'Todos') {
      query = query..where((t) => t.muscleGroup.equals(_filtroGrupo));
    }
    if (_filtroTexto.isNotEmpty) {
      query = query..where((t) => CustomExpression<bool>("name LIKE '%$_filtroTexto%'"));
    }

    _exercisesStream = query.watch();
  }

  Future<void> _guardarSeleccion() async {
    if (_seleccionados.isEmpty) return;

    // Filtramos por seguridad por si acaso
    final aInsertar = _seleccionados.difference(_yaAsignados);
    if (aInsertar.isEmpty) {
      if (mounted) Navigator.pop(context);
      return;
    }

    await database.batch((b) {
      b.insertAll(
        database.routineExercises,
        aInsertar.map((exerciseId) {
          return RoutineExercisesCompanion.insert(
            routineDayId: widget.routineDayId,
            exerciseId: exerciseId,
            sortOrder: const Value(0),
          );
        }).toList(),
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
                              'Agregar ejercicios',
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
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        border: Border.all(color: borderColor),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextField(
                        onChanged: (value) {
                          setState(() {
                            _filtroTexto = value;
                            _loadExercises();
                          });
                        },
                        decoration: const InputDecoration(
                          icon: Icon(Icons.search, color: Colors.grey),
                          hintText: 'Buscar ejercicio',
                          hintStyle: TextStyle(color: Colors.grey),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _grupos.map((grupo) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: FilterChipWidget(
                              label: grupo,
                              isSelected: _filtroGrupo == grupo,
                              primaryColor: primaryGreen,
                              onTap: () {
                                setState(() {
                                  _filtroGrupo = grupo;
                                  _loadExercises();
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 25),
                    StreamBuilder<List<Exercise>>(
                      stream: _exercisesStream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        final ejercicios = snapshot.data ?? [];
                        if (ejercicios.isEmpty) {
                          return const Center(
                            child: Text('No hay ejercicios para este filtro', style: TextStyle(color: Colors.grey)),
                          );
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Catálogo', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F))),
                                Text('${ejercicios.length} ejercicios', style: const TextStyle(fontSize: 13, color: Colors.grey)),
                              ],
                            ),
                            const SizedBox(height: 15),
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: ejercicios.length,
                              separatorBuilder: (context, index) => const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final ej = ejercicios[index];
                                final yaEsta = _yaAsignados.contains(ej.id);
                                final isSelected = _seleccionados.contains(ej.id);
                                
                                if (yaEsta) {
                                  // Mostrar como no seleccionable
                                  return Container(
                                    padding: const EdgeInsets.all(15),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF5F5F5),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: borderColor, width: 1.5),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 60,
                                          height: 60,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFE0E0E0),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: const Icon(Icons.fitness_center, color: Colors.grey, size: 28),
                                        ),
                                        const SizedBox(width: 15),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(ej.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.grey)),
                                              const SizedBox(height: 4),
                                              Text('Ya agregado', style: const TextStyle(fontSize: 13, color: Colors.grey)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                                
                                return ExerciseCard(
                                  title: ej.name,
                                  subtitle: '${ej.variantCount} variantes · ${ej.level}',
                                  isSelected: isSelected,
                                  showCheckbox: true,
                                  onTap: () {
                                    setState(() {
                                      if (isSelected) {
                                        _seleccionados.remove(ej.id);
                                      } else {
                                        _seleccionados.add(ej.id);
                                      }
                                    });
                                  },
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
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
                      const Text('Seleccionados', style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFFE0F2F1), borderRadius: BorderRadius.circular(12)),
                        child: Text('${_seleccionados.length}', style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _seleccionados.isEmpty ? null : _guardarSeleccion,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        disabledBackgroundColor: const Color(0xFFE0E0E0),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(
                        'Guardar',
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
}