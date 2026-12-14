import 'package:material_ui/material_ui.dart';
import 'package:volu/screens/agregar_ejercicios_screen.dart';

class RutinaScreen extends StatefulWidget {
  const RutinaScreen({super.key});

  @override
  State<RutinaScreen> createState() => _RutinaScreenState();
}

class _RutinaScreenState extends State<RutinaScreen> {
  // Datos de ejemplo para simular la rutina guardada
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
    const Color textColor = Color(0xFF1F1F1F);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Un fondo gris muy suave para contrastar las tarjetas blancas
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              const Text(
                'Rutina',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Programa Semanal',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),

              // LISTA DE DÍAS
              Expanded(
                child: ListView.builder(
                  itemCount: _rutinaSemanal.length,
                  itemBuilder: (context, index) {
                    final dia = _rutinaSemanal.keys.elementAt(index);
                    final ejercicios = _rutinaSemanal[dia]!;
                    return _buildDiaCard(dia, ejercicios, primaryGreen, borderColor);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para construir la tarjeta de cada día
  Widget _buildDiaCard(String dia, List<String> ejercicios, Color primaryGreen, Color borderColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Columna de Textos (Día y Ejercicios)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dia,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 6),
                if (ejercicios.isEmpty)
                  const Text(
                    'Sin ejercicios',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  )
                else
                  ...ejercicios.map((ejercicio) => Padding(
                        padding: const EdgeInsets.only(bottom: 2.0),
                        child: Text(
                          ejercicio,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF1565C0), // Azul oscuro
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )),
              ],
            ),
          ),
          
          // Botón de Agregar Ejercicio
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => AgregarEjerciciosScreen(diaSeleccionado: dia),
              ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFE0F2F1), // Fondo verde muy claro
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.add, size: 16, color: primaryGreen),
                  const SizedBox(width: 4),
                  Text(
                    'Agregar ejercicio',
                    style: TextStyle(
                      color: primaryGreen,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}