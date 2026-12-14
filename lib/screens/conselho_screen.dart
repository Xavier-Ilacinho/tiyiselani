import 'package:flutter/material.dart';

import '../data/conselhos.dart';
import '../models/humor.dart';
import '../widgets/icone_humor.dart';

/// Ecrã "Conselho do dia": responde ao humor escolhido no check-in.
class ConselhoScreen extends StatelessWidget {
  final Humor humor;
  final String nota; // texto opcional escrito no check-in

  const ConselhoScreen({
    super.key,
    required this.humor,
    this.nota = '',
  });

  static const verde = Color(0xFF6EDC5F);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final conselho = conselhoDoDia(humor.index);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// 🔹 BACKGROUND NO TOPO
          SizedBox(
            height: height * 0.40,
            width: double.infinity,
            child: Image.asset('assets/icon/bg2.png', fit: BoxFit.cover),
          ),

          /// 🔹 GRADIENTE
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.3),
                  Colors.black.withValues(alpha: 0.85),
                  Colors.black.withValues(alpha: 0.95),
                ],
                stops: const [0.0, 0.15, 0.4, 0.8],
              ),
            ),
          ),

          /// 🔹 CONTEÚDO
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  /// 🔙 VOLTAR
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  Image.asset('assets/icon/logo1.png', height: 60),
                  const SizedBox(height: 15),

                  const Text(
                    'Conselho do dia',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),

                  /// 🔹 HUMOR ESCOLHIDO
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: humor.fundo,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: humor.cor),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconeHumor(humor, tamanho: 18),
                        const SizedBox(width: 8),
                        Text(
                          'Hoje sentes-te: ${humor.rotulo}',
                          style: const TextStyle(color: Colors.white, fontSize: 13),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// 🔹 CARTÃO DO CONSELHO
                  _Cartao(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.format_quote, color: verde, size: 22),
                            SizedBox(width: 6),
                            Text(
                              'Para ti, hoje',
                              style: TextStyle(color: Colors.white54, fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          conselho.titulo,
                          style: const TextStyle(
                            color: verde,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          conselho.mensagem,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// 🔹 PRÁTICA DE HOJE
                  _Cartao(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.spa, color: verde, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Prática de hoje',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                conselho.pratica,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// 🔹 O QUE O UTILIZADOR PARTILHOU (opcional)
                  if (nota.isNotEmpty) ...[
                    const SizedBox(height: 15),
                    _Cartao(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'O que partilhaste',
                            style: TextStyle(color: Colors.white54, fontSize: 12),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '"$nota"',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  /// 🔹 APOIO EXTRA PARA DIAS MUITO DIFÍCEIS
                  if (humor.precisaApoio) ...[
                    const SizedBox(height: 15),
                    _Cartao(
                      borda: Colors.orangeAccent,
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.favorite, color: Colors.orangeAccent, size: 20),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Se sentes que não estás em segurança, procura já uma pessoa de confiança ou os serviços de emergência da tua zona. Não tens de passar por isto sozinho.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 25),

                  /// 🔹 BOTÃO CONCLUIR
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5FAF3C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                      onPressed: () =>
                          Navigator.popUntil(context, (route) => route.isFirst),
                      child: const Text(
                        'Concluir',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Fazer novo check-in',
                      style: TextStyle(color: verde),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Cartão escuro e translúcido usado neste ecrã.
class _Cartao extends StatelessWidget {
  final Widget child;
  final Color? borda;

  const _Cartao({required this.child, this.borda});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borda ?? Colors.white12),
      ),
      child: child,
    );
  }
}
