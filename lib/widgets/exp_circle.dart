import 'package:flutter/material.dart';
import '../screens/nivel_detalle_screen.dart';

class ExpCircle extends StatelessWidget {
  final int nivel;
  final double expActual;
  final double expMax;

  const ExpCircle({
    super.key,
    required this.nivel,
    required this.expActual,
    required this.expMax,
  });

  @override
  Widget build(BuildContext context) {
    double progreso = (expActual / expMax).clamp(0, 1);

    return InkWell(
      borderRadius: BorderRadius.circular(60),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => NivelDetalleScreen(
              nivel: nivel,
              expActual: expActual,
              expMax: expMax,
            ),
          ),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: CircularProgressIndicator(
                  value: progreso,
                  strokeWidth: 10,
                  backgroundColor: Colors.grey[300],
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Colors.green,
                  ),
                ),
              ),
              Column(
                children: [
                  Text(
                    "Nv $nivel",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white, // 🔹 texto en blanco
                    ),
                  ),
                  Text(
                    "${(progreso * 100).toStringAsFixed(0)}%",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white, // 🔹 texto en blanco
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "${expActual.toInt()} / ${expMax.toInt()} XP",
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white, // 🔹 texto en blanco
            ),
          ),
        ],
      ),
    );
  }
}
