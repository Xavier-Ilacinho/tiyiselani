import 'package:flutter/material.dart';

import '../theme/cores.dart';
import 'botao_circular.dart';

/// Estrutura comum dos ecrãs: imagem no topo que desvanece para preto,
/// botão de voltar opcional e conteúdo com scroll.
class EcraBase extends StatelessWidget {
  const EcraBase({
    super.key,
    required this.children,
    this.imagemTopo = 'assets/icon/bg2.png',
    this.alturaImagem = 0.40,
    this.mostrarVoltar = true,
    this.acaoDireita,
    this.padding = const EdgeInsets.fromLTRB(20, 10, 20, 24),
  });

  final List<Widget> children;
  final String? imagemTopo;
  final double alturaImagem;
  final bool mostrarVoltar;
  final Widget? acaoDireita;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final altura = MediaQuery.sizeOf(context).height * alturaImagem;
    return Scaffold(
      backgroundColor: Cores.fundo,
      body: Stack(
        children: [
          if (imagemTopo != null) ...[
            SizedBox(
              height: altura,
              width: double.infinity,
              child: Image.asset(imagemTopo!, fit: BoxFit.cover),
            ),
            Container(
              height: altura + 1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x26000000), Color(0x8C000000), Cores.fundo],
                  stops: [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ],
          SafeArea(
            child: SingleChildScrollView(
              padding: padding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (mostrarVoltar || acaoDireita != null)
                    Row(
                      children: [
                        if (mostrarVoltar) BotaoCircular.voltar(context),
                        const Spacer(),
                        if (acaoDireita != null) acaoDireita!,
                      ],
                    ),
                  ...children,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
