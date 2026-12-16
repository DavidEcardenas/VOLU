import 'package:material_ui/material_ui.dart';
import '../widgets/registro/set_input_row.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final List<Map<String, dynamic>> _ejerciciosDelDia = [
    {'dia': 'Lunes', 'nombre': 'Press de banca', 'series': 1},
    {'dia': 'Lunes', 'nombre': 'Press inclinado', 'series': 1},
    {'dia': 'Miércoles', 'nombre': 'Aperturas con mancuernas', 'series': 1},
    {'dia': 'Viernes', 'nombre': 'Fondos en paralelas', 'series': 1},
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF1565C0);
    const Color borderColor = Color(0xFFE0E0E0);

    final Map<String, List<Map<String, dynamic>>> ejerciciosPorDia = {};
    for (var ej in _ejerciciosDelDia) {
      ejerciciosPorDia.putIfAbsent(ej['dia'], () => []).add(ej);
    }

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
                    const Text('Registro', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F))),
                    const SizedBox(height: 5),
                    const Text('Peso y repeticiones por set', style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 25),
                    ...ejerciciosPorDia.entries.map((entry) => _buildDiaCard(entry.key, entry.value, borderColor, primaryBlue)),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: borderColor, width: 1))),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registro guardado correctamente')));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Guardar registro', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiaCard(String dia, List<Map<String, dynamic>> ejercicios, Color borderColor, Color primaryBlue) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: borderColor, width: 1)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(dia, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F))),
          const SizedBox(height: 10),
          const Row(
            children: [
              SizedBox(width: 40, child: Text('Set', style: TextStyle(fontSize: 12, color: Colors.grey))),
              Expanded(child: Center(child: Text('Peso (kg)', style: TextStyle(fontSize: 12, color: Colors.grey)))),
              Expanded(child: Center(child: Text('Repeticiones', style: TextStyle(fontSize: 12, color: Colors.grey)))),
              SizedBox(width: 40),
            ],
          ),
          const SizedBox(height: 8),
          ...ejercicios.map((ej) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(ej['nombre'], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1F1F1F))),
                    GestureDetector(
                      onTap: () => setState(() => ej['series']++),
                      child: Text('+ Set', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: primaryBlue)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: ej['series'],
                  itemBuilder: (context, index) => SetInputRow(setNumber: index + 1, borderColor: borderColor),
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