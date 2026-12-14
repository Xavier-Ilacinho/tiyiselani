import 'package:flutter/material.dart';

import '../models/humor.dart';

/// Rosto desenhado para cada humor (em vez de emojis, que mudam de
/// telemóvel para telemóvel). Desenhado numa grelha de 24x24, como no mockup.
class IconeHumor extends StatelessWidget {
  const IconeHumor(this.humor, {super.key, this.tamanho = 28, this.cor});

  final Humor humor;
  final double tamanho;
  final Color? cor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: humor.rotulo,
      child: CustomPaint(
        size: Size.square(tamanho),
        painter: _PintorRosto(humor, cor ?? humor.cor),
      ),
    );
  }
}

/// Círculo com o rosto, a borda e o fundo na cor do humor.
class CirculoHumor extends StatelessWidget {
  const CirculoHumor(this.humor, {super.key, this.diametro = 50, this.destacado = true});

  final Humor humor;
  final double diametro;
  final bool destacado;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: diametro,
      height: diametro,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: destacado ? humor.fundo : Colors.white10,
        border: Border.all(
          color: destacado ? humor.cor : Colors.white24,
          width: 2,
        ),
      ),
      alignment: Alignment.center,
      child: IconeHumor(humor, tamanho: diametro * 0.56),
    );
  }
}

class _PintorRosto extends CustomPainter {
  _PintorRosto(this.humor, this.cor);

  final Humor humor;
  final Color cor;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24;
    canvas.scale(s);
    final traco = Paint()
      ..color = cor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(const Offset(12, 12), 9, traco);
    canvas.drawCircle(const Offset(9, 10), 1.1, traco..style = PaintingStyle.fill);
    canvas.drawCircle(const Offset(15, 10), 1.1, traco);
    traco.style = PaintingStyle.stroke;

    final boca = Path();
    switch (humor) {
      case Humor.muitoBem:
        boca
          ..moveTo(7.5, 14)
          ..cubicTo(8.7, 16.2, 10.2, 17, 12, 17)
          ..cubicTo(13.8, 17, 15.3, 16.2, 16.5, 14);
      case Humor.bem:
        boca
          ..moveTo(8.5, 14.5)
          ..cubicTo(9.5, 15.7, 10.6, 16.3, 12, 16.3)
          ..cubicTo(13.4, 16.3, 14.5, 15.7, 15.5, 14.5);
      case Humor.normal:
        boca
          ..moveTo(8.5, 15.5)
          ..lineTo(15.5, 15.5);
      case Humor.triste:
        boca
          ..moveTo(8.5, 16.5)
          ..cubicTo(9.5, 15.3, 10.6, 14.7, 12, 14.7)
          ..cubicTo(13.4, 14.7, 14.5, 15.3, 15.5, 16.5);
      case Humor.muitoMal:
        boca
          ..moveTo(7.5, 17)
          ..cubicTo(8.7, 14.8, 10.2, 14, 12, 14)
          ..cubicTo(13.8, 14, 15.3, 14.8, 16.5, 17);
    }
    canvas.drawPath(boca, traco);
  }

  @override
  bool shouldRepaint(_PintorRosto old) => old.humor != humor || old.cor != cor;
}
