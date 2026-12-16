import 'package:material_ui/material_ui.dart';
import '../widgets/rutina/dia_card.dart';
import 'agregar_ejercicios_screen.dart';

class RutinaScreen extends StatefulWidget {
  const RutinaScreen({super.key});

  @override
  State<RutinaScreen> createState() => _RutinaScreenState();
}

class _RutinaScreenState extends State<RutinaScreen> {
  final Map<String, List<String>> _rutinaSemanal = {
    'Lunes': ['Press de banca', 'Press inclinado'],
    'Martes': [],
    'Miércoles': ['Aperturas con mancuernas'],
    'Jueves': [],
    'Viernes': ['Fondos en paralelas'],
    'Sábado': [],
    'Domingo': [],
  };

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
              const Text('Rutina', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F))),
              const SizedBox(height: 5),
              const Text('Programa Semanal', style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500)),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: _rutinaSemanal.length,
                  itemBuilder: (context, index) {
                    final dia = _rutinaSemanal.keys.elementAt(index);
                    final ejercicios = _rutinaSemanal[dia]!;
                    return DiaCard(
                      dia: dia,
                      ejercicios: ejercicios,
                      primaryGreen: primaryGreen,
                      borderColor: borderColor,
                      onAgregar: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => AgregarEjerciciosScreen(diaSeleccionado: dia),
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
}