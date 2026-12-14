import 'package:material_ui/material_ui.dart';
import 'detalle_ejercicio_screen.dart';

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});

  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  String _selectedMuscle = 'Pecho';
  String _selectedLevel = 'Todos';

  final List<Map<String, String>> exercises = [
    {'title': 'Press de banca', 'subtitle': '3 variantes · Básico', 'level': 'Básico'},
    {'title': 'Press inclinado', 'subtitle': '2 variantes · Intermedio', 'level': 'Intermedio'},
    {'title': 'Aperturas con mancuernas', 'subtitle': '2 variantes · Básico', 'level': 'Básico'},
    {'title': 'Fondos en paralelas', 'subtitle': '1 variante · Avanzado', 'level': 'Avanzado'},
  ];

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
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F)),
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

              // FILTROS MÚSCULO
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip("Pecho", _selectedMuscle == "Pecho", primaryGreen),
                    const SizedBox(width: 10),
                    _buildFilterChip("Espalda", _selectedMuscle == "Espalda", primaryGreen),
                    const SizedBox(width: 10),
                    _buildFilterChip("Bíceps", _selectedMuscle == "Bíceps", primaryGreen),
                    const SizedBox(width: 10),
                    _buildFilterChip("...", false, primaryGreen),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              
              // FILTROS NIVEL
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip("Todos", _selectedLevel == "Todos", primaryGreen),
                    const SizedBox(width: 10),
                    _buildFilterChip("Básico", _selectedLevel == "Básico", primaryGreen),
                    const SizedBox(width: 10),
                    _buildFilterChip("Intermedio", _selectedLevel == "Intermedio", primaryGreen),
                    const SizedBox(width: 10),
                    _buildFilterChip("Avanz.", _selectedLevel == "Avanz.", primaryGreen),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // LISTA DE EJERCICIOS
              Expanded(
                child: ListView.separated(
                  itemCount: exercises.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 15),
                  itemBuilder: (context, index) {
                    final exercise = exercises[index];
                    return _buildExerciseCard(
                      title: exercise['title']!,
                      subtitle: exercise['subtitle']!,
                      borderColor: borderColor,
                      onTap: () {
                        // Navegación normal, ahora el Navigator está anidado en el main.dart
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => DetalleEjercicioScreen(
                              nombreEjercicio: exercise['title']!,
                            ),
                          ),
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

  Widget _buildFilterChip(String label, bool isSelected, Color primaryColor) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (label == "Todos" || label == "Básico" || label == "Intermedio" || label == "Avanz.") {
            _selectedLevel = label;
          } else if (label != "...") {
            _selectedMuscle = label;
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: primaryColor, width: 1.5),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : primaryColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildExerciseCard({
    required String title,
    required String subtitle,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F0F0),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.play_arrow_outlined, color: Color(0xFF555555), size: 30),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1565C0)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 13, color: Color(0xFF00796B)),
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