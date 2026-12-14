/// Conselhos do dia, organizados pelo humor escolhido no check-in.
///
/// Índices de humor (iguais aos de CheckInScreen.moods):
/// 0 = Muito bem, 1 = Bem, 2 = Normal, 3 = Triste, 4 = Muito mal
class Conselho {
  final String titulo;
  final String mensagem;
  final String pratica;

  const Conselho({
    required this.titulo,
    required this.mensagem,
    required this.pratica,
  });
}

const Map<int, List<Conselho>> conselhosPorHumor = {
  0: [
    Conselho(
      titulo: 'Partilha a tua luz',
      mensagem:
          'Os dias bons também são para ser vividos com atenção. Repara no que te trouxe esta alegria e guarda isso contigo.',
      pratica: 'Envia uma mensagem a alguém que te faz bem e diz-lhe porquê.',
    ),
    Conselho(
      titulo: 'Semeia hoje',
      mensagem:
          'Quando a energia está alta, é o momento certo para começar aquilo que tens adiado.',
      pratica: 'Dá o primeiro passo numa tarefa que andas a empurrar.',
    ),
    Conselho(
      titulo: 'Agradece',
      mensagem:
          'A gratidão faz um dia bom durar mais. Os mais velhos sempre lembram: quem agradece o pouco, recebe o muito.',
      pratica: 'Escreve três coisas pelas quais estás grato hoje.',
    ),
  ],
  1: [
    Conselho(
      titulo: 'Mantém o ritmo',
      mensagem:
          'Estar bem é fruto de pequenos cuidados. Continua a fazer o que te tem feito bem.',
      pratica: 'Bebe água, faz uma pausa curta e respira fundo três vezes.',
    ),
    Conselho(
      titulo: 'Passo a passo',
      mensagem:
          'Não é preciso correr. Quem caminha com calma também chega, e chega inteiro.',
      pratica: 'Escolhe uma só prioridade para hoje e termina-a.',
    ),
    Conselho(
      titulo: 'Cuida das tuas raízes',
      mensagem:
          'Uma árvore aguenta o vento porque tem raízes fundas. A família e os amigos são as tuas.',
      pratica: 'Liga a alguém da tua família só para saber como está.',
    ),
  ],
  2: [
    Conselho(
      titulo: 'O normal também conta',
      mensagem:
          'Nem todos os dias precisam de ser extraordinários. Um dia tranquilo também é uma vitória.',
      pratica: 'Faz uma caminhada de 10 minutos sem o telemóvel.',
    ),
    Conselho(
      titulo: 'Pequenas alegrias',
      mensagem:
          'Às vezes a alegria está escondida nas coisas simples: uma música, uma conversa, um bom chá.',
      pratica: 'Ouve uma música de que gostas muito, com atenção.',
    ),
    Conselho(
      titulo: 'Arruma por fora, arruma por dentro',
      mensagem:
          'Pôr ordem num pequeno espaço à tua volta ajuda a pôr ordem nos pensamentos.',
      pratica: 'Arruma a tua mesa ou o teu quarto durante 15 minutos.',
    ),
  ],
  3: [
    Conselho(
      titulo: 'Está tudo bem não estar bem',
      mensagem:
          'A tristeza também passa, como a chuva passa. Não precisas de a esconder nem de a enfrentar sozinho.',
      pratica: 'Conta a alguém de confiança como te sentes hoje.',
    ),
    Conselho(
      titulo: 'Sê gentil contigo',
      mensagem:
          'Fala contigo como falarias com um amigo querido que estivesse a passar pelo mesmo.',
      pratica: 'Escreve uma frase de carinho para ti próprio.',
    ),
    Conselho(
      titulo: 'Um passo pequeno',
      mensagem:
          'Hoje não precisas de resolver tudo. Basta um passo pequeno na direcção certa.',
      pratica: 'Sai um pouco ao sol ou à janela e respira devagar.',
    ),
  ],
  4: [
    Conselho(
      titulo: 'Não estás sozinho',
      mensagem:
          'Dias muito difíceis pesam, mas não duram para sempre. Pedir ajuda é um sinal de força, não de fraqueza.',
      pratica: 'Fala hoje com alguém em quem confias: família, amigo ou um profissional.',
    ),
    Conselho(
      titulo: 'Primeiro, respira',
      mensagem:
          'Quando tudo parece demais, volta ao básico: respirar, beber água, descansar.',
      pratica: 'Inspira 4 segundos, segura 4, expira 6. Repete cinco vezes.',
    ),
    Conselho(
      titulo: 'Um dia de cada vez',
      mensagem:
          'Não precisas de carregar a semana inteira hoje. Só este dia, só este momento.',
      pratica: 'Faz uma coisa simples que te traga algum conforto.',
    ),
  ],
};

/// Escolhe um conselho para o humor dado, que muda a cada dia.
Conselho conselhoDoDia(int humor, {DateTime? data}) {
  final lista = conselhosPorHumor[humor] ?? conselhosPorHumor[2]!;
  final d = data ?? DateTime.now();
  final diaDoAno = d.difference(DateTime(d.year)).inDays;
  return lista[diaDoAno % lista.length];
}
