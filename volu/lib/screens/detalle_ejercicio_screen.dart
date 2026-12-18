import 'package:material_ui/material_ui.dart';
import '../database/database.dart';

class DetalleEjercicioScreen extends StatelessWidget {
  final Exercise ejercicio;

  const DetalleEjercicioScreen({super.key, required this.ejercicio});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00796B);
    const Color borderColor = Color(0xFFE0E0E0);
    const Color textColor = Color(0xFF1F1F1F);

    final pasos = (ejercicio.steps ?? '')
        .split('\n')
        .where((s) => s.trim().isNotEmpty)
        .toList();
    final variantes = (ejercicio.variants ?? '')
        .split('|')
        .where((s) => s.trim().isNotEmpty)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Row(
                  children: const [
                    Icon(Icons.chevron_left, color: Color(0xFF1565C0), size: 20),
                    SizedBox(width: 4),
                    Text(
                      'Volver al catálogo',
                      style: TextStyle(
                        color: Color(0xFF1565C0),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                ejercicio.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  _buildTag(ejercicio.muscleGroup, isFilled: true, primaryGreen: primaryGreen),
                  const SizedBox(width: 10),
                  _buildTag(ejercicio.level, isFilled: false, primaryGreen: primaryGreen),
                ],
              ),
              const SizedBox(height: 25),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  border: Border.all(color: borderColor, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Músculo principal',
                            style: TextStyle(
                              color: primaryGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ejercicio.primaryMuscle ?? '—',
                            style: TextStyle(
                              color: textColor.withValues(alpha: 0.8),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Equipo',
                            style: TextStyle(
                              color: primaryGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ejercicio.equipment ?? '—',
                            style: TextStyle(
                              color: textColor.withValues(alpha: 0.8),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F0F0),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor, width: 1.5),
                ),
                child: const Center(
                  child: Icon(
                    Icons.play_arrow_outlined,
                    size: 50,
                    color: Color(0xFF555555),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Cómo hacerlo',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 15),
              if (pasos.isEmpty)
                const Text('Sin instrucciones detalladas', style: TextStyle(color: Colors.grey))
              else
                ...List.generate(pasos.length, (i) => _buildPaso(i + 1, pasos[i])),
              const SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Variantes',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  Text(
                    '${ejercicio.variantCount} variantes',
                    style: TextStyle(
                      color: primaryGreen,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              if (variantes.isEmpty)
                const Text('Sin variantes registradas', style: TextStyle(color: Colors.grey))
              else
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: variantes
                        .map((v) => Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: _buildVarianteChip(v),
                            ))
                        .toList(),
                  ),
                ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTag(String text, {required bool isFilled, required Color primaryGreen}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: isFilled ? primaryGreen : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: primaryGreen, width: 1.5),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isFilled ? Colors.white : primaryGreen,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildPaso(int numero, String texto) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: const Color(0xFFE0F2F1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text(
                numero.toString(),
                style: const TextStyle(
                  color: Color(0xFF00796B),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              texto,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF333333),
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVarianteChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFBDBDBD), width: 1),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF1565C0),
          fontWeight: FontWeight.w500,
          fontSize: 13,
        ),
      ),
    );
  }
}