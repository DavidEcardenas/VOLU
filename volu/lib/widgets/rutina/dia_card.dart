import 'package:material_ui/material_ui.dart';

class DiaCard extends StatelessWidget {
  final String dia;
  final List<String> ejercicios;
  final Color primaryGreen;
  final Color borderColor;
  final VoidCallback onAgregar;
  final VoidCallback? onQuitar;

  const DiaCard({
    super.key,
    required this.dia,
    required this.ejercicios,
    required this.primaryGreen,
    required this.borderColor,
    required this.onAgregar,
    this.onQuitar,
  });

  @override
  Widget build(BuildContext context) {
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
          // Columna izquierda: día y ejercicios
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dia,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1F1F1F)),
                ),
                const SizedBox(height: 6),
                if (ejercicios.isEmpty)
                  const Text('Sin ejercicios', style: TextStyle(fontSize: 14, color: Colors.grey))
                else
                  ...ejercicios.map((ejercicio) => Padding(
                        padding: const EdgeInsets.only(bottom: 2.0),
                        child: Text(
                          ejercicio,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF1565C0),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Columna derecha: botones apilados
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: onAgregar,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F2F1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add, size: 16, color: primaryGreen),
                      const SizedBox(width: 4),
                      Text(
                        'Agregar ejercicio',
                        style: TextStyle(color: primaryGreen, fontWeight: FontWeight.w600, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
              if (onQuitar != null && ejercicios.isNotEmpty) ...[
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: onQuitar,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEBEE), // Rojo muy claro
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.remove, size: 16, color: Colors.redAccent),
                        SizedBox(width: 4),
                        Text(
                          'Quitar ejercicio',
                          style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}