import 'package:material_ui/material_ui.dart';

class ProgresoScreen extends StatelessWidget {
  const ProgresoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00796B);
    const Color primaryBlue = Color(0xFF1565C0);
    const Color borderColor = Color(0xFFE0E0E0);
    const Color textColor = Color(0xFF1F1F1F);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              const Text(
                'Progreso',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: textColor),
              ),
              const SizedBox(height: 5),
              const Text(
                'Evolución de tu volumen de entrenamiento',
                style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 25),

              // 1. TARJETA PRINCIPAL (Semana actual vs anterior)
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Semana 6',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE3F2FD), // Azul muy claro
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Datos de ejemplo',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: primaryBlue),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          '3.360 kg',
                          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: textColor),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE3F2FD),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '+12,0 %',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: primaryBlue),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Respecto a la semana 5: 3.000 kg',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 2. TARJETA DEL GRÁFICO
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor, width: 1),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Volumen semanal',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
                        ),
                        Text(
                          '6 semanas',
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    // Gráfico personalizado
                    SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: _LineChartPainter(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 3. TARJETA "CÓMO SE CALCULA"
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA), // Fondo gris muy suave
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Cómo se calcula',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Volumen: suma de series × repeticiones × peso de todos los ejercicios de la semana.',
                      style: TextStyle(fontSize: 13, color: Color(0xFF555555), height: 1.4),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Progreso: (volumen actual − anterior) ÷ volumen anterior × 100.',
                      style: TextStyle(fontSize: 13, color: Color(0xFF555555), height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Clase que dibuja el gráfico de líneas personalizado
class _LineChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color = const Color(0xFF1565C0)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final paintDot = Paint()
      ..color = const Color(0xFF1565C0)
      ..style = PaintingStyle.fill;

    final paintGrid = Paint()
      ..color = const Color(0xFFEEEEEE)
      ..strokeWidth = 1;

    final textStyle = const TextStyle(color: Colors.grey, fontSize: 10);
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    // Datos de ejemplo (los 6 puntos)
    final List<double> data = [2400, 2700, 2600, 2900, 3000, 3360];
    const double minY = 2000;
    const double maxY = 3600;

    // Márgenes para los ejes
    const double leftPadding = 40;
    const double bottomPadding = 25;
    const double topPadding = 10;
    const double rightPadding = 10;

    final double chartWidth = size.width - leftPadding - rightPadding;
    final double chartHeight = size.height - bottomPadding - topPadding;

    // 1. Dibujar líneas de la cuadrícula y etiquetas Y
    final List<int> yLabels = [2000, 2400, 2800, 3200, 3600];
    for (int val in yLabels) {
      final double y = topPadding + chartHeight * (1 - (val - minY) / (maxY - minY));
      canvas.drawLine(Offset(leftPadding, y), Offset(size.width - rightPadding, y), paintGrid);

      // Texto Y
      textPainter.text = TextSpan(text: val.toString(), style: textStyle);
      textPainter.layout();
      textPainter.paint(canvas, Offset(leftPadding - textPainter.width - 8, y - textPainter.height / 2));
    }

    // 2. Dibujar la línea y los puntos
    final Path path = Path();
    final List<Offset> points = [];

    for (int i = 0; i < data.length; i++) {
      final double x = leftPadding + (chartWidth / (data.length - 1)) * i;
      final double y = topPadding + chartHeight * (1 - (data[i] - minY) / (maxY - minY));
      final offset = Offset(x, y);
      points.add(offset);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }

      // Texto X (Sem 1, Sem 2...)
      textPainter.text = TextSpan(
        text: 'Sem ${i + 1}',
        style: TextStyle(
          color: i == data.length - 1 ? const Color(0xFF1565C0) : Colors.grey,
          fontSize: 10,
          fontWeight: i == data.length - 1 ? FontWeight.bold : FontWeight.normal,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(x - textPainter.width / 2, size.height - bottomPadding + 8));
    }

    canvas.drawPath(path, paintLine);

    // Dibujar los puntos (el último más grande y con anillo)
    for (int i = 0; i < points.length; i++) {
      if (i == points.length - 1) {
        // Último punto resaltado
        canvas.drawCircle(points[i], 6, Paint()..color = Colors.white);
        canvas.drawCircle(points[i], 5, paintDot);
        canvas.drawCircle(points[i], 8, Paint()..color = const Color(0xFF1565C0).withValues(alpha: 0.2));
      } else {
        canvas.drawCircle(points[i], 3, paintDot);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}