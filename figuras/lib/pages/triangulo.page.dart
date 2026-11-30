import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TrianguloPage extends StatefulWidget {
  const TrianguloPage({Key? key}) : super(key: key);

  @override
  _TrianguloPageState createState() => _TrianguloPageState();
}

class _TrianguloPageState extends State<TrianguloPage> {
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();
  String resultado = "";

  @override
  void dispose() {
    num1.dispose();
    num2.dispose();
    super.dispose();
  }

  Widget iconoMedida({required bool esAltura}) {
    return SizedBox(
      width: 28,
      height: 28,
      child: CustomPaint(
        painter: IconoTrianguloPainter(esAltura: esAltura),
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
                      Icons.change_history_rounded,
                      color: Color(0xFFFF4D4D),
                      size: 32,
                    ),
                  ),
                  const Text(
                    "Calculadora de Triángulo",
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
                    controller: num1,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    decoration: estiloCampo("Base", esAltura: false),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: num2,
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
                            double n1 = double.tryParse(num1.text) ?? 0;
                            double n2 = double.tryParse(num2.text) ?? 0;
                            setState(() {
                              resultado = "Área: ${(n1 * n2) / 2}";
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
                            double n1 = double.tryParse(num1.text) ?? 0;
                            setState(() {
                              resultado = "Perímetro: ${n1 + n1 + n1}";
                            });
                          },
                          icon: const Icon(Icons.border_outer_rounded, size: 19),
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

class IconoTrianguloPainter extends CustomPainter {
  final bool esAltura;

  IconoTrianguloPainter({required this.esAltura});

  @override
  void paint(Canvas canvas, Size size) {
    final trianguloPaint = Paint()
      ..color = Colors.white54
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final medidaPaint = Paint()
      ..color = const Color(0xFFFF4D4D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.5, size.height * 0.16)
      ..lineTo(size.width * 0.88, size.height * 0.78)
      ..lineTo(size.width * 0.12, size.height * 0.78)
      ..close();

    canvas.drawPath(path, trianguloPaint);

    if (esAltura) {
      canvas.drawLine(
        Offset(size.width * 0.5, size.height * 0.18),
        Offset(size.width * 0.5, size.height * 0.78),
        medidaPaint,
      );
    } else {
      canvas.drawLine(
        Offset(size.width * 0.12, size.height * 0.88),
        Offset(size.width * 0.88, size.height * 0.88),
        medidaPaint,
      );
    }
  }

  @override
  bool shouldRepaint(IconoTrianguloPainter oldDelegate) {
    return oldDelegate.esAltura != esAltura;
  }
}