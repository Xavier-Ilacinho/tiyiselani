import 'package:flutter/material.dart';
import 'checkin_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;

    return Scaffold(
      body: Stack(
        children: [
          /// 🔹 Background
          SizedBox.expand(
            child: Image.asset('assets/icon/bg.jpg', fit: BoxFit.cover),
          ),

          /// 🔹 Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withValues(alpha: 0.75),
                  Colors.black.withValues(alpha: 0.3),
                  Colors.black.withValues(alpha: 0.85),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          /// 🔹 Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
              child: Column(
                children: [
                  /// 🔹 ESPAÇO SUPERIOR
                  SizedBox(height: height * 0.02),

                  /// 🔹 LOGO + NOME
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/icon/logo1.png',
                        height: height * 0.13,
                      ),
                      Transform.translate(
                        offset: const Offset(0, -8),
                        child: const Text(
                          "Tiyiselani",
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      
                      /// 🔹 SLOGAN COM TRAÇOS
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "— ",
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF6EDC5F),
                            ),
                          ),
                          Text(
                            "Um passo melhor, todos os dias.",
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF6EDC5F),
                            ),
                          ),
                          Text(
                            " —",
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF6EDC5F),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  /// 🔹 ESPAÇO APÓS SLOGAN
                  SizedBox(height: height * 0.03),

                  /// 🔹 DESCRIÇÃO
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        height: 1.5,
                      ),
                      children: [
                        TextSpan(text: "Apoio emocional inteligente\n"),
                        TextSpan(text: "para uma vida com mais "),
                        TextSpan(
                          text: "equilíbrio",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: ",\n"),
                        TextSpan(
                          text: "força",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: " e "),
                        TextSpan(
                          text: "propósito",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: "."),
                      ],
                    ),
                  ),

                  /// 🔹 ESPAÇO FLEXÍVEL
                  const Spacer(),

                  /// 🔹 FEATURES COM TRAÇOS DE SEPARAÇÃO - ESPAÇAMENTO CORRIGIDO
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// Feature 1
                        const Expanded(
                          child: FeatureItemHighlighted(
                            icon: Icons.favorite_border,
                            text: "Conversa",
                            subtitle: "com empatia",
                          ),
                        ),
                        
                        /// 🔹 TRAÇO VERTICAL 1
                        Container(
                          width: 1.5,
                          height: 55,
                          color: Colors.white.withValues(alpha: 0.3),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                        
                        /// Feature 2
                        const Expanded(
                          child: FeatureItemHighlighted(
                            icon: Icons.psychology,
                            text: "Entende",
                            subtitle: "o que sentes",
                          ),
                        ),
                        
                        /// 🔹 TRAÇO VERTICAL 2
                        Container(
                          width: 1.5,
                          height: 55,
                          color: Colors.white.withValues(alpha: 0.3),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                        
                        /// Feature 3
                        const Expanded(
                          child: FeatureItemHighlighted(
                            icon: Icons.spa,
                            text: "Apoia",
                            subtitle: "o teu dia",
                          ),
                        ),
                        
                        /// 🔹 TRAÇO VERTICAL 3
                        Container(
                          width: 1.5,
                          height: 55,
                          color: Colors.white.withValues(alpha: 0.3),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                        
                        /// Feature 4 - COM TAMANHO DE FONTE AJUSTADO PARA NÃO QUEBRAR
                        Expanded(
                          child: FeatureItemHighlighted(
                            icon: Icons.show_chart,
                            text: "Acompanha",
                            subtitle: "teu progresso",
                            // 🔹 Forçando o texto a não quebrar
                            textScale: 0.95, // Reduz ligeiramente o texto
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// 🔹 ESPAÇO ENTRE FEATURES E BOTÃO
                  SizedBox(height: height * 0.035),

                  /// 🔹 BOTÃO
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 6,
                      ),
                      onPressed: () {
                        // TODO: Navegar para próxima tela
                        Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CheckInScreen(),
                              ),
                            );
                      },
                      child: const Text(
                        "Começar →",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  /// 🔹 LOGIN
                  GestureDetector(
                    onTap: () {
                      // TODO: Ir para tela de login
                    },
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                        children: [
                          TextSpan(text: "Já tem uma conta? "),
                          TextSpan(
                            text: "Entrar",
                            style: TextStyle(
                              color: Color(0xFF6EDC5F),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// 🔹 ESPAÇO INFERIOR
                  SizedBox(height: height * 0.04),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔹 Feature item widget com controle de escala de texto
class FeatureItemHighlighted extends StatelessWidget {
  final IconData icon;
  final String text;
  final String subtitle;
  final double? textScale; // 🔹 Escala opcional do texto principal

  const FeatureItemHighlighted({
    super.key,
    required this.icon,
    required this.text,
    required this.subtitle,
    this.textScale,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: const Color(0xFF6EDC5F), size: 26),
        const SizedBox(height: 10),
        /// 🔹 Texto principal com escala ajustável
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
            textScaler: TextScaler.linear(textScale ?? 1.0),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}