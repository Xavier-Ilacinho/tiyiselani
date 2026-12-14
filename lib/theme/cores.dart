import 'package:flutter/material.dart';

/// Todas as cores do Tiyiselani. Não escrever cores à mão nos ecrãs.
abstract final class Cores {
  // Base
  static const fundo = Color(0xFF000000);
  static const superficie = Color(0xFF141414);
  static const texto = Color(0xFFFFFFFF);
  static const textoSecundario = Color(0xBFFFFFFF); // 75%
  static const textoSuave = Color(0x99FFFFFF); // 60%
  static const cartao = Color(0x12FFFFFF); // 7%
  static const cartaoEscuro = Color(0xE6141414); // 90%
  static const borda = Color(0x1FFFFFFF); // 12%

  // Marca
  static const verde = Color(0xFF6EDC5F);
  static const verdeBotao = Color(0xFF5FAF3C);
  static const alerta = Color(0xFFFFAB40); // apoio e "Muito mal"

  // Capulana (padrões A, B e C)
  static const capulanaLaranja = Color(0xFFE8862A);
  static const capulanaVerdeEscuro = Color(0xFF0F3F3B);
  static const lima = Color(0xFFB5E36B);
  static const areia = Color(0xFFD8CFB8);
  static const creme = Color(0xFFFFF3D6);
}
