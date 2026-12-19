import 'package:material_ui/material_ui.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../database/database.dart';

class DetalleEjercicioScreen extends StatefulWidget {
  final Exercise ejercicio;

  const DetalleEjercicioScreen({super.key, required this.ejercicio});

  @override
  State<DetalleEjercicioScreen> createState() => _DetalleEjercicioScreenState();
}

class _DetalleEjercicioScreenState extends State<DetalleEjercicioScreen> {
  YoutubePlayerController? _controller;

  @override
  void initState() {
    super.initState();
    final url = widget.ejercicio.videoUrl;
    if (url != null && url.isNotEmpty) {
      // 1. Usar el nuevo método estático convertUrlToId
      final videoId = YoutubePlayerController.convertUrlToId(url);
      if (videoId != null) {
        // 2. Usar el constructor fromVideoId + YoutubePlayerParams
        _controller = YoutubePlayerController.fromVideoId(
          videoId: videoId,
          autoPlay: false,
          params: const YoutubePlayerParams(
            mute: false,
            showFullscreenButton: true,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    // 3. Usar close() en lugar de dispose()
    _controller?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00796B);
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
              // Botón Volver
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

              // Título y Etiquetas
              Text(
                widget.ejercicio.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  _buildTag(widget.ejercicio.muscleGroup, isFilled: true, primaryGreen: primaryGreen),
                  const SizedBox(width: 10),
                  _buildTag(widget.ejercicio.level, isFilled: false, primaryGreen: primaryGreen),
                ],
              ),
              const SizedBox(height: 25),

              // Tarjeta de Información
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
                            widget.ejercicio.primaryMuscle ?? '—',
                            style: TextStyle(color: textColor.withValues(alpha: 0.8), fontSize: 14),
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
                            widget.ejercicio.equipment ?? '—',
                            style: TextStyle(color: textColor.withValues(alpha: 0.8), fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // Reproductor de video integrado (nueva API)
              if (_controller != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: YoutubePlayer(
                    controller: _controller!,
                  ),
                )
              else
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F0F0),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderColor, width: 1.5),
                  ),
                  child: const Center(
                    child: Text(
                      'Este ejercicio no tiene video disponible',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
              const SizedBox(height: 25),

              // Descripción
              const Text(
                'Cómo hacerlo',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                widget.ejercicio.description ?? 'Sin descripción disponible.',
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF333333),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 25),

              // Variantes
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
                    '${widget.ejercicio.variantCount} variantes',
                    style: TextStyle(
                      color: primaryGreen,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildVarianteChip("Con mancuernas"),
                    const SizedBox(width: 10),
                    _buildVarianteChip("Agarre cerrado"),
                    const SizedBox(width: 10),
                    _buildVarianteChip("Con pausa"),
                  ],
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