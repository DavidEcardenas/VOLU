import 'package:material_ui/material_ui.dart';
import '../widgets/catalogo/filter_chip.dart';
import '../widgets/catalogo/exercise_card.dart';

class AgregarEjerciciosScreen extends StatefulWidget {
  final String diaSeleccionado;

  const AgregarEjerciciosScreen({super.key, required this.diaSeleccionado});

  @override
  State<AgregarEjerciciosScreen> createState() => _AgregarEjerciciosScreenState();
}

class _AgregarEjerciciosScreenState extends State<AgregarEjerciciosScreen> {
  final Set<String> _seleccionados = {};

  final List<Map<String, String>> _todosLosEjercicios = [
    {'title': 'Press de banca', 'subtitle': '3 variantes · Básico'},
    {'title': 'Press inclinado', 'subtitle': '2 variantes · Intermedio'},
    {'title': 'Aperturas con mancuernas', 'subtitle': '2 variantes · Básico'},
    {'title': 'Fondos en paralelas', 'subtitle': '1 variante · Avanzado'},
  ];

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
                            decoration: BoxDecoration(border: Border.all(color: borderColor), borderRadius: BorderRadius.circular(8)),
                            child: const Icon(Icons.arrow_back, size: 20, color: Color(0xFF1565C0)),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Agregar ejercicios', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F))),
                            Text('Rutina · ${widget.diaSeleccionado}', style: TextStyle(fontSize: 14, color: primaryGreen, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(border: Border.all(color: borderColor), borderRadius: BorderRadius.circular(10)),
                      child: const TextField(
                        decoration: InputDecoration(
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
                        children: [
                          FilterChipWidget(label: "Todos", isSelected: true, primaryColor: primaryGreen, onTap: () {}),
                          const SizedBox(width: 10),
                          FilterChipWidget(label: "Press", isSelected: false, primaryColor: primaryGreen, onTap: () {}),
                          const SizedBox(width: 10),
                          FilterChipWidget(label: "Aperturas", isSelected: false, primaryColor: primaryGreen, onTap: () {}),
                          const SizedBox(width: 10),
                          FilterChipWidget(label: "Fondos", isSelected: false, primaryColor: primaryGreen, onTap: () {}),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Catálogo', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F))),
                        Text('${_todosLosEjercicios.length} ejercicios', style: const TextStyle(fontSize: 13, color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 15),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _todosLosEjercicios.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final ej = _todosLosEjercicios[index];
                        final isSelected = _seleccionados.contains(ej['title']);
                        return ExerciseCard(
                          title: ej['title']!,
                          subtitle: ej['subtitle']!,
                          isSelected: isSelected,
                          showCheckbox: true,
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                _seleccionados.remove(ej['title']);
                              } else {
                                _seleccionados.add(ej['title']!);
                              }
                            });
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: borderColor, width: 1))),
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
                      onPressed: _seleccionados.isEmpty ? null : () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        disabledBackgroundColor: const Color(0xFFE0E0E0),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(
                        'Guardar',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _seleccionados.isEmpty ? Colors.grey.shade600 : Colors.white),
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