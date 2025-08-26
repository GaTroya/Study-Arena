import 'package:flutter/material.dart';

class NivelDetalleScreen extends StatefulWidget {
  final int nivel;
  final double expActual;
  final double expMax;

  const NivelDetalleScreen({
    super.key,
    required this.nivel,
    required this.expActual,
    required this.expMax,
  });

  @override
  State<NivelDetalleScreen> createState() => _NivelDetalleScreenState();
}

class _NivelDetalleScreenState extends State<NivelDetalleScreen>
    with SingleTickerProviderStateMixin {
  static const int maxNivel = 25;
  static const double _itemWidth = 110; // ancho de cada “nodo” de nivel en la lista
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // Centrar el scroll en el nivel actual al entrar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToLevel(widget.nivel, animated: false);
    });
  }

  void _scrollToLevel(int nivel, {bool animated = true}) {
    final screenWidth = MediaQuery.of(context).size.width;
    final target = (nivel - 1) * _itemWidth - (screenWidth - _itemWidth) / 2;
    final clamped = target
        .clamp(_scrollController.position.minScrollExtent,
        _scrollController.position.maxScrollExtent)
        .toDouble(); // 👈 conversión segura a double
    if (animated) {
      _scrollController.animateTo(
        clamped,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    } else {
      _scrollController.jumpTo(clamped);
    }
  }

  int _monedasPorNivel(int nivel) => 50 + (nivel * 10);

  @override
  Widget build(BuildContext context) {
    final nivel = widget.nivel.clamp(1, maxNivel).toInt(); // 👈 forzado a int
    final progreso =
    (widget.expActual / widget.expMax).clamp(0, 1).toDouble(); // 👈 forzado a double
    final expRestante =
    (widget.expMax - widget.expActual).clamp(0, widget.expMax).toDouble(); // 👈 forzado a double

    return Scaffold(
      appBar: AppBar(
        title: const Text("📊 Progreso de niveles"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            tooltip: "Ir a mi nivel",
            onPressed: () => _scrollToLevel(nivel),
            icon: const Icon(Icons.my_location),
          ),
        ],
      ),
      body: Column(
        children: [
          // ---------- Tarjeta de estado actual ----------
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: _CurrentStatusCard(
              nivel: nivel,
              expActual: widget.expActual,
              expMax: widget.expMax,
              progreso: progreso,
              expRestante: expRestante,
              monedasSiguiente: _monedasPorNivel(nivel),
            ),
          ),



          // ---------- Línea de niveles horizontal ----------
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ListView.builder(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,
                itemCount: maxNivel,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) {
                  final level = index + 1;
                  final isCurrent = level == nivel;
                  final achieved = level < nivel;

                  return SizedBox(
                    width: _itemWidth,
                    child: _LevelNode(
                      level: level,
                      rewardCoins: _monedasPorNivel(level),
                      isCurrent: isCurrent,
                      achieved: achieved,
                      isFirst: level == 1,
                      isLast: level == maxNivel,
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.vertical(top: Radius.circular(16)),
                          ),
                          builder: (_) => _LevelInfoSheet(
                            level: level,
                            rewardCoins: _monedasPorNivel(level),
                            isCurrent: isCurrent,
                            achieved: achieved,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================
// Widgets auxiliares
// =====================

class _CurrentStatusCard extends StatelessWidget {
  final int nivel;
  final double expActual;
  final double expMax;
  final double progreso;
  final double expRestante;
  final int monedasSiguiente;

  const _CurrentStatusCard({
    required this.nivel,
    required this.expActual,
    required this.expMax,
    required this.progreso,
    required this.expRestante,
    required this.monedasSiguiente,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.deepPurple.shade100, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nivel + XP actual
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.military_tech,
                    color: Colors.deepPurple),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Nivel $nivel",
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                  ),
                ),
              ),
              _Badge(
                  text: "+$monedasSiguiente 💰 al subir", color: Colors.green),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progreso,
              minHeight: 14,
              backgroundColor: Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation(Colors.deepPurple),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("${expActual.toInt()} / ${expMax.toInt()} XP",
                  style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w600)),
              Text("Faltan ${expRestante.toInt()} XP",
                  style: const TextStyle(
                      color: Colors.orange, fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color color;

  const _Badge({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
            color: color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}

class _LevelNode extends StatelessWidget {
  final int level;
  final int rewardCoins;
  final bool isCurrent;
  final bool achieved;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onTap;

  const _LevelNode({
    required this.level,
    required this.rewardCoins,
    required this.isCurrent,
    required this.achieved,
    required this.isFirst,
    required this.isLast,
    required this.onTap,
  });

  Color get _nodeColor {
    if (isCurrent) return Colors.deepPurple;
    if (achieved) return Colors.green;
    return Colors.grey.shade300;
  }

  Color get _lineColor {
    if (achieved) return Colors.green;
    if (isCurrent) return Colors.deepPurple;
    return Colors.grey.shade300;
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontWeight: isCurrent ? FontWeight.w800 : FontWeight.w600,
      color: isCurrent
          ? Colors.deepPurple
          : (achieved ? Colors.green.shade700 : Colors.black87),
    );

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Línea + Nodo + Línea
            SizedBox(
              height: 80,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.only(right: 6),
                      decoration: BoxDecoration(
                        color: isFirst ? Colors.transparent : _lineColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: isCurrent
                          ? [
                        BoxShadow(
                          color: Colors.deepPurple.withOpacity(0.35),
                          blurRadius: 16,
                          spreadRadius: 2,
                        )
                      ]
                          : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                      border: Border.all(color: _nodeColor, width: 3),
                    ),
                    child: Center(
                      child: isCurrent
                          ? const Icon(Icons.star,
                          color: Colors.deepPurple)
                          : Text(
                        "$level",
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: achieved
                              ? Colors.green.shade700
                              : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.only(left: 6),
                      decoration: BoxDecoration(
                        color: isLast ? Colors.transparent : _lineColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.monetization_on,
                  color:
                  achieved || isCurrent ? Colors.amber.shade700 : Colors.grey,
                  size: 18,
                ),
                const SizedBox(width: 4),
                Text("+$rewardCoins", style: textStyle),
              ],
            ),
            const SizedBox(height: 4),
            Text("Nivel $level", style: textStyle.copyWith(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _LevelInfoSheet extends StatelessWidget {
  final int level;
  final int rewardCoins;
  final bool isCurrent;
  final bool achieved;

  const _LevelInfoSheet({
    required this.level,
    required this.rewardCoins,
    required this.isCurrent,
    required this.achieved,
  });

  @override
  Widget build(BuildContext context) {
    final stateLabel = isCurrent
        ? "Nivel actual"
        : achieved
        ? "Completado"
        : "Por alcanzar";

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(
                backgroundColor: isCurrent
                    ? Colors.deepPurple.withOpacity(0.15)
                    : achieved
                    ? Colors.green.withOpacity(0.15)
                    : Colors.grey.withOpacity(0.15),
                child: Icon(
                  isCurrent
                      ? Icons.star
                      : achieved
                      ? Icons.check
                      : Icons.flag_outlined,
                  color: isCurrent
                      ? Colors.deepPurple
                      : achieved
                      ? Colors.green
                      : Colors.grey,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                "Nivel $level • $stateLabel",
                style: const TextStyle(
                    fontWeight: FontWeight.w800, fontSize: 16),
              ),
              const Spacer(),
              Row(
                children: [
                  const Icon(Icons.monetization_on, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text("+$rewardCoins",
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Al alcanzar este nivel obtendrás $rewardCoins monedas. ¡Sigue avanzando para desbloquear más recompensas!",
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
