import 'package:flutter/material.dart';

import '../theme/cores.dart';

/// Logótipo e título centrados, com subtítulo opcional.
class CabecalhoEcra extends StatelessWidget {
  const CabecalhoEcra({super.key, required this.titulo, this.subtitulo, this.alturaLogo = 60});

  final String titulo;
  final String? subtitulo;
  final double alturaLogo;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/icon/logo1.png', height: alturaLogo, semanticLabel: 'Logótipo Tiyiselani'),
        const SizedBox(height: 12),
        Text(
          titulo,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Cores.texto),
        ),
        if (subtitulo != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitulo!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, color: Cores.textoSecundario),
          ),
        ],
      ],
    );
  }
}
