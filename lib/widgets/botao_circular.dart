import 'package:flutter/material.dart';

/// Botão redondo (46 px) usado para voltar e para o perfil.
class BotaoCircular extends StatelessWidget {
  const BotaoCircular({
    super.key,
    required this.icone,
    required this.onPressed,
    required this.descricao,
  });

  final IconData icone;
  final VoidCallback? onPressed;
  final String descricao;

  /// Botão de voltar ao ecrã anterior.
  factory BotaoCircular.voltar(BuildContext context) => BotaoCircular(
        icone: Icons.arrow_back,
        descricao: 'Voltar',
        onPressed: () => Navigator.maybePop(context),
      );

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      shape: const CircleBorder(),
      child: IconButton(
        icon: Icon(icone, color: Colors.white),
        tooltip: descricao,
        onPressed: onPressed,
        constraints: const BoxConstraints.tightFor(width: 46, height: 46),
      ),
    );
  }
}
