import 'package:flutter/material.dart';

import '../theme/cores.dart';

/// Cartão escuro e translúcido, com cantos de 20.
class Cartao extends StatelessWidget {
  const Cartao({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.corBorda,
    this.corFundo,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? corBorda;
  final Color? corFundo;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: corFundo ?? Cores.cartao,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: corBorda ?? Cores.borda),
      ),
      child: child,
    );
  }
}
