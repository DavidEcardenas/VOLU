import 'package:material_ui/material_ui.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  // Simulamos los ejercicios que el usuario tiene en su rutina para hoy
  final List<Map<String, dynamic>> _ejerciciosDelDia = [
    {'dia': 'Lunes', 'nombre': 'Press de banca', 'series': 1},
    {'dia': 'Lunes', 'nombre': 'Press inclinado', 'series': 1},
    {'dia': 'Miércoles', 'nombre': 'Aperturas con mancuernas', 'series': 1},
    {'dia': 'Viernes', 'nombre': 'Fondos en paralelas', 'series': 1},
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF1565C0); // Azul del botón guardar
    const Color borderColor = Color(0xFFE0E0E0);
    const Color textColor = Color(0xFF1F1F1F);

    // Agrupamos los ejercicios por día para mostrarlos en tarjetas
    final Map<String, List<Map<String, dynamic>>> ejerciciosPorDia = {};
    for (var ej in _ejerciciosDelDia) {
      ejerciciosPorDia.putIfAbsent(ej['dia'], () => []).add(ej);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // --- CONTENIDO SCROLLABLE ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    const Text(
                      'Registro',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: textColor),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Peso y repeticiones por set',
                      style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 25),

                    // LISTA DE TARJETAS POR DÍA
                    ...ejerciciosPorDia.entries.map((entry) {
                      return _buildDiaCard(entry.key, entry.value, borderColor, primaryBlue);
                    }),
                    
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),

            // --- BOTÓN GUARDAR FIJO ABAJO ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: borderColor, width: 1)),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Registro guardado correctamente')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Guardar registro',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget para construir la tarjeta de un día
  Widget _buildDiaCard(String dia, List<Map<String, dynamic>> ejercicios, Color borderColor, Color primaryBlue) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título del Día
          Text(
            dia,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F)),
          ),
          const SizedBox(height: 10),

          // Encabezados de la tabla (Set, Peso, Reps)
          Row(
            children: [
              const SizedBox(width: 40, child: Text('Set', style: TextStyle(fontSize: 12, color: Colors.grey))),
              const Expanded(child: Center(child: Text('Peso (kg)', style: TextStyle(fontSize: 12, color: Colors.grey)))),
              const Expanded(child: Center(child: Text('Repeticiones', style: TextStyle(fontSize: 12, color: Colors.grey)))),
              const SizedBox(width: 40), // Espacio para el botón de añadir set
            ],
          ),
          const SizedBox(height: 8),

          // Lista de ejercicios de ese día
          ...ejercicios.map((ej) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nombre del ejercicio y botón + Set
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      ej['nombre'],
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1F1F1F)),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          ej['series']++; // Añadir una serie más
                        });
                      },
                      child: Text(
                        '+ Set',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: primaryBlue),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Filas de series dinámicas
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: ej['series'],
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        children: [
                          // Número de Set
                          SizedBox(
                            width: 40,
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                            ),
                          ),
                          // Input Peso
                          Expanded(
                            child: Container(
                              height: 40,
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FA), // Gris muy claro
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: borderColor),
                              ),
                              child: const TextField(
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: '—',
                                  hintStyle: TextStyle(color: Colors.grey),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.only(bottom: 8), // Centrar texto
                                ),
                              ),
                            ),
                          ),
                          // Input Reps
                          Expanded(
                            child: Container(
                              height: 40,
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FA),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: borderColor),
                              ),
                              child: const TextField(
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: '—',
                                  hintStyle: TextStyle(color: Colors.grey),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.only(bottom: 8),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 40), // Espacio para alinear con el encabezado
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
              ],
            );
          }),
        ],
      ),
    );
  }
}