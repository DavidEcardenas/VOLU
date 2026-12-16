import 'package:material_ui/material_ui.dart';
import '../database/database.dart';
import '../main.dart';
import '../widgets/catalogo/filter_chip.dart';
import '../widgets/catalogo/exercise_card.dart';
import 'detalle_ejercicio_screen.dart';

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});

  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  String _selectedMuscle = 'Pecho';
  String _selectedLevel = 'Todos';

  // Lista completa de grupos musculares según tu catálogo
  final List<String> _muscleGroups = [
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
  }

  void _loadExercises() {
    var query = database.select(database.exercises)
      ..where((t) => t.muscleGroup.equals(_selectedMuscle));

    if (_selectedLevel != 'Todos') {
      query = query..where((t) => t.level.equals(_selectedLevel));
    }

    _exercisesStream = query.watch();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00796B);
    const Color borderColor = Color(0xFFE0E0E0);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Catálogo',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: borderColor),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.settings, size: 20, color: Colors.grey),
                      onPressed: () {
                        
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // FILTROS MÚSCULO (dinámicos con todos los grupos)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _muscleGroups.map((muscle) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: FilterChipWidget(
                        label: muscle,
                        isSelected: _selectedMuscle == muscle,
                        primaryColor: primaryGreen,
                        onTap: () {
                          setState(() {
                            _selectedMuscle = muscle;
                            _loadExercises();
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 10),

              // FILTROS NIVEL
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    FilterChipWidget(
                      label: "Todos",
                      isSelected: _selectedLevel == "Todos",
                      primaryColor: primaryGreen,
                      onTap: () {
                        setState(() {
                          _selectedLevel = "Todos";
                          _loadExercises();
                        });
                      },
                    ),
                    const SizedBox(width: 10),
                    FilterChipWidget(
                      label: "Básico",
                      isSelected: _selectedLevel == "Básico",
                      primaryColor: primaryGreen,
                      onTap: () {
                        setState(() {
                          _selectedLevel = "Básico";
                          _loadExercises();
                        });
                      },
                    ),
                    const SizedBox(width: 10),
                    FilterChipWidget(
                      label: "Intermedio",
                      isSelected: _selectedLevel == "Intermedio",
                      primaryColor: primaryGreen,
                      onTap: () {
                        setState(() {
                          _selectedLevel = "Intermedio";
                          _loadExercises();
                        });
                      },
                    ),
                    const SizedBox(width: 10),
                    FilterChipWidget(
                      label: "Avanz.",
                      isSelected: _selectedLevel == "Avanz.",
                      primaryColor: primaryGreen,
                      onTap: () {
                        setState(() {
                          _selectedLevel = "Avanz.";
                          _loadExercises();
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // LISTA DE EJERCICIOS DESDE DB
              Expanded(
                child: StreamBuilder<List<Exercise>>(
                  stream: _exercisesStream,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }
                    final exercises = snapshot.data ?? [];
                    if (exercises.isEmpty) {
                      return const Center(
                        child: Text(
                          'No hay ejercicios para estos filtros',
                          style: TextStyle(color: Colors.grey),
                        ),
                      );
                    }
                    return ListView.separated(
                      itemCount: exercises.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 15),
                      itemBuilder: (context, index) {
                        final exercise = exercises[index];
                        return ExerciseCard(
                          title: exercise.name,
                          subtitle: '${exercise.variantCount} variantes · ${exercise.level}',
                          borderColor: borderColor,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => DetalleEjercicioScreen(
                                  nombreEjercicio: exercise.name,
                                ),
                              ),
                            );
                          },
                        );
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
}