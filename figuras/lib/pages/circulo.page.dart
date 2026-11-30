import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CirculoPage extends StatefulWidget {
  const CirculoPage({Key? key}) : super(key: key);

  @override
  _CirculoPageState createState() => _CirculoPageState();
}

class _CirculoPageState extends State<CirculoPage> {
  final TextEditingController radioCtrl = TextEditingController();
  String resultado = "";

  @override
  void dispose() {
    radioCtrl.dispose();
    super.dispose();
  }

  Widget iconoRadio() {
    return SizedBox(
      width: 28,
      height: 28,
      child: CustomPaint(
        painter: _IconoRadioPainter(),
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
                color: const Color(0xFF18181C).withOpacity(0.95),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFFF4D4D).withOpacity(0.35)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.55),
                    blurRadius: 28,
                    offset: const Offset(0, 14),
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
                      color: const Color(0xFFFF4D4D).withOpacity(0.14),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.circle_outlined,
                      color: Color(0xFFFF4D4D),
                      size: 32,
                    ),
                  ),
                  const Text(
                    "Calculadora de Círculo",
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
                    "Calcula el área o el perímetro con el radio",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: Colors.white60,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: radioCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    decoration: InputDecoration(
                      labelText: "Radio",
                      labelStyle: const TextStyle(color: Colors.white70, fontSize: 15),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 12, right: 8),
                        child: iconoRadio(),
                      ),
                      prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
                      filled: true,
                      fillColor: Colors.black.withOpacity(0.35),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.14)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: Color(0xFFFF4D4D), width: 1.8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            double r = double.tryParse(radioCtrl.text) ?? 0;
                            double area = pi * r * r;
                            setState(() {
                              resultado = "Área: ${area.toStringAsFixed(2)}";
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
                            double r = double.tryParse(radioCtrl.text) ?? 0;
                            double perimetro = 2 * pi * r;
                            setState(() {
                              resultado = "Perímetro: ${perimetro.toStringAsFixed(2)}";
                            });
                          },
                          icon: const Icon(Icons.panorama_fish_eye_rounded, size: 19),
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
                          ? Colors.white.withOpacity(0.03)
                          : const Color(0xFFE53935).withOpacity(0.14),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: resultado.isEmpty
                            ? Colors.white.withOpacity(0.1)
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
                              ? "Ingresa el radio para calcular"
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

class _IconoRadioPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final centro = Offset(size.width * 0.5, size.height * 0.5);
    final radio = size.width * 0.38;

    final circuloPaint = Paint()
      ..color = Colors.white54
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final lineaRadioPaint = Paint()
      ..color = const Color(0xFFFF4D4D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final puntoCentroPaint = Paint()
      ..color = const Color(0xFFFF4D4D)
      ..style = PaintingStyle.fill;

    // Círculo exterior
    canvas.drawCircle(centro, radio, circuloPaint);

    // Línea del radio desde el centro hacia la derecha
    canvas.drawLine(
      centro,
      Offset(centro.dx + radio, centro.dy),
      lineaRadioPaint,
    );

    // Punto central
    canvas.drawCircle(centro, 2.5, puntoCentroPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}