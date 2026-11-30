import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RectanguloPage extends StatefulWidget {
  const RectanguloPage({Key? key}) : super(key: key);

  @override
  _RectanguloPageState createState() => _RectanguloPageState();
}

class _RectanguloPageState extends State<RectanguloPage> {
  final TextEditingController baseCtrl = TextEditingController();
  final TextEditingController alturaCtrl = TextEditingController();
  String resultado = "";

  @override
  void dispose() {
    baseCtrl.dispose();
    alturaCtrl.dispose();
    super.dispose();
  }

  Widget iconoMedida({required bool esAltura}) {
    return SizedBox(
      width: 28,
      height: 28,
      child: CustomPaint(
        painter: IconoRectanguloPainter(esAltura: esAltura),
      ),
    );
  }

  InputDecoration estiloCampo(String texto, {required bool esAltura}) {
    return InputDecoration(
      labelText: texto,
      labelStyle: const TextStyle(color: Colors.white70, fontSize: 15),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 12, right: 8),
        child: iconoMedida(esAltura: esAltura),
      ),
      prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      filled: true,
      fillColor: const Color(0xFF121215),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFFF4D4D), width: 1.8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0E0E10),
            Color(0xFF1A1113),
            Color(0xFF2A0C10),
          ],
        ),
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF18181C),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFFF4D4D), width: 1.2),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black87,
                    blurRadius: 24,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C1417),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.rectangle_outlined,
                      color: Color(0xFFFF4D4D),
                      size: 32,
                    ),
                  ),
                  const Text(
                    "Calculadora de Rectángulo",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Calcula el área o el perímetro al instante",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: Colors.white60,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: baseCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    decoration: estiloCampo("Base", esAltura: false),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: alturaCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    decoration: estiloCampo("Altura", esAltura: true),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            double b = double.tryParse(baseCtrl.text) ?? 0;
                            double h = double.tryParse(alturaCtrl.text) ?? 0;
                            setState(() {
                              resultado = "Área: ${b * h}";
                            });
                          },
                          icon: const Icon(Icons.calculate_outlined, size: 19),
                          label: const Text(
                            "Área",
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE53935),
                            foregroundColor: Colors.white,
                            elevation: 4,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            double b = double.tryParse(baseCtrl.text) ?? 0;
                            double h = double.tryParse(alturaCtrl.text) ?? 0;
                            setState(() {
                              resultado = "Perímetro: ${2 * (b + h)}";
                            });
                          },
                          icon: const Icon(Icons.crop_landscape_rounded, size: 19),
                          label: const Text(
                            "Perímetro",
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Color(0xFFFF4D4D), width: 1.4),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                    decoration: BoxDecoration(
                      color: resultado.isEmpty
                          ? const Color(0xFF1E1E24)
                          : const Color(0xFF2B1215),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: resultado.isEmpty
                            ? Colors.white12
                            : const Color(0xFFFF5252),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          resultado.isEmpty ? "RESULTADO" : "RESULTADO OBTENIDO",
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                            color: Colors.white54,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          resultado.isEmpty
                              ? "Ingresa los valores para calcular"
                              : resultado,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: resultado.isEmpty ? 14 : 20,
                            fontWeight: resultado.isEmpty
                                ? FontWeight.normal
                                : FontWeight.bold,
                            color: resultado.isEmpty
                                ? Colors.white54
                                : const Color(0xFFFF8A80),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class IconoRectanguloPainter extends CustomPainter {
  final bool esAltura;

  IconoRectanguloPainter({required this.esAltura});

  @override
  void paint(Canvas canvas, Size size) {
    final rectPaint = Paint()
      ..color = Colors.white54
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final medidaPaint = Paint()
      ..color = const Color(0xFFFF4D4D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromLTWH(
      size.width * 0.14,
      size.height * 0.24,
      size.width * 0.72,
      size.height * 0.50,
    );

    canvas.drawRect(rect, rectPaint);

    if (esAltura) {
      // Línea vertical resaltada a la izquierda para representar la altura
      canvas.drawLine(
        Offset(size.width * 0.06, rect.top),
        Offset(size.width * 0.06, rect.bottom),
        medidaPaint,
      );
    } else {
      // Línea horizontal resaltada abajo para representar la base
      canvas.drawLine(
        Offset(rect.left, size.height * 0.85),
        Offset(rect.right, size.height * 0.85),
        medidaPaint,
      );
    }
  }

  @override
  bool shouldRepaint(IconoRectanguloPainter oldDelegate) {
    return oldDelegate.esAltura != esAltura;
  }
}