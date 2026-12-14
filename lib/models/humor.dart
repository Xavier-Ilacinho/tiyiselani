import 'package:flutter/material.dart';

/// Os 5 humores do check-in. A ordem (index 0 a 4) é a usada em
/// `conselhosPorHumor`.
enum Humor {
  muitoBem('Muito bem', Color(0xFF6EDC5F)),
  bem('Bem', Color(0xFFB5E36B)),
  normal('Normal', Color(0xFFD8CFB8)),
  triste('Triste', Color(0xFF8AB8F2)),
  muitoMal('Muito mal', Color(0xFFFFAB40));

  const Humor(this.rotulo, this.cor);

  final String rotulo;
  final Color cor;

  /// Fundo suave com a cor do humor.
  Color get fundo => cor.withValues(alpha: 0.13);

  /// Em "Muito mal" mostramos primeiro o apoio.
  bool get precisaApoio => this == Humor.muitoMal;
}
