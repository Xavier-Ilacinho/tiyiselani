# Tiyiselani

App móvel Flutter de bem-estar emocional, com inspiração em expressões e referências culturais moçambicanas. Objectivo: não ser uma app genérica de motivação, mas dar conforto emocional, conselhos e mensagens inspiradas na sabedoria dos mais velhos.

## Recuperação (2026-12-11)
O computador onde o projecto estava foi roubado. Este projecto foi reconstruído a partir das cópias que ficaram no chat do Claude:
- Código recuperado: estado de 2026-12-05 (onboarding, check-in, conselho do dia, conselhos.dart, teste do onboarding).
- Imagens originais (logo1.png, bg.jpg, bg2.png) recuperadas do mockup, idênticas às originais.
- A pasta `android/` é recriada com `preparar.bat` (`flutter create`), com as versões do Flutter instalado.
- Refeito a 2026-12-11: `lib/theme/`, `lib/models/humor.dart`, `lib/widgets/` e a letra Nunito.
- PERDIDO (feito depois no Claude do VS Code, sem cópia): `perfil_screen.dart`, `contactos_apoio.dart`, canal `tiyiselani/telefone` em MainActivity.kt, `capturas/`, histórico git e o ícone da app. Refazer seguindo a secção "Design aprovado".

## Como trabalhar
- Responder em português (variante de Moçambique/Portugal, tratar o utilizador por "tu" nos textos da app).
- Design: fundo escuro e acolhedor, gradiente preto, verde de destaque `#6EDC5F` (botões `#4CAF50` / `#5FAF3C`), logótipo `assets/icon/logo1.png`, fundos `assets/icon/bg.jpg` e `assets/icon/bg2.png`.
- Mockups pensados para o Huawei P Smart 2021. Não acrescentar barra de navegação inferior se não estiver no mockup aprovado.
- Não inventar provérbios ou expressões em Xichangana/línguas locais: pedir ao utilizador.

## Ambiente (computador novo, Windows)
- Flutter em `%USERPROFILE%\dev\flutter` (instalado com o projecto SafeWork). Confirmar a versão com `flutter --version`.
- Android: confirmar com `flutter doctor` (Android Studio/SDK e licenças). O Huawei P Smart 2021 (PPA-LX2, Android 10) precisa de depuração USB e, se não aparecer, do HiSuite com HDB ligado.
- Plugins como `shared_preferences` precisam do Developer Mode do Windows ligado.
- A ligação a dl.google.com pode falhar; se o NDK não descarregar, instalar à mão (android-ndk-r28c → Sdk\ndk\28.2.13676358).
- Lições do PC antigo: com o Java 25 do Android Studio é preciso Gradle ≥ 9.1.0; o template do Flutter 3.44 já usa Gradle 9.1.0 / AGP 9.0.1 / Kotlin 2.3.20 e `android.builtInKotlin=false`.

## Estrutura e estado (recuperado)
- `lib/main.dart` → `OnboardingScreen`, com `temaTiyiselani()`.
- `lib/theme/cores.dart`: todas as cores (`Cores.verde`, `Cores.verdeBotao`, `Cores.alerta`, capulana…). Não escrever cores à mão nos ecrãs.
- `lib/theme/tema.dart`: tema escuro com a letra Nunito (assets/fonts, 400/600/700/800, licença OFL). `ElevatedButton` já sai verde, largura total, 52 de altura.
- `lib/models/humor.dart`: `enum Humor` (rótulo, cor do humor, `fundo`, `precisaApoio`). O `index` liga a `conselhosPorHumor`.
- `lib/widgets/`: `IconeHumor` / `CirculoHumor` (rostos desenhados com CustomPainter, iguais ao mockup), `Cartao`, `BotaoCircular` (+ `.voltar`), `CabecalhoEcra`, `EcraBase` (imagem no topo a desvanecer, voltar, acção à direita, scroll).
- `lib/screens/onboarding_screen.dart`: logo, slogan, 4 destaques, "Começar →" → Check-in.
- `lib/screens/checkin_screen.dart`: 5 humores com `IconeHumor` e borda na cor do humor, nota opcional (máx. 300), "Continuar" → `ConselhoScreen`.
- `lib/screens/conselho_screen.dart`: recebe `Humor`; conselho do dia, prática de hoje, nota, cartão de apoio quando humor = 4.
- `lib/data/conselhos.dart`: 3 conselhos por humor; `conselhoDoDia(humor)`.
- `lib/screens/home_screen.dart`: modelo antigo, não usado.
- `test/widget_test.dart` (onboarding) e `test/humores_test.dart` (conselhos por humor, check-in com 5 humores).
- Os ecrãs antigos ainda não usam `EcraBase`/`Cartao`; migrar ao mexer neles.
- Ainda não existe: Início, Sobre ti, Abertura, PIN, Perfil, Apoio, Sobre, O teu caminho, persistência (ver "Design aprovado").

## Pendente
- Seguir o mockup aprovado, ecrã a ecrã.
- Base de dados local para check-ins (drift ou sqflite) e `shared_preferences` para definições; IA só no futuro, através de um servidor próprio (nunca a chave na app).
- Provérbios reais em Xichangana (os actuais são provisórios).
- Ícone da app: o logo1.png é largo (3000x1212); fazer uma versão quadrada antes de usar flutter_launcher_icons.
- Confirmar os números de apoio (116, 117, 119, 198) com fonte oficial antes de publicar.

## Design aprovado (mockup de 2026-12-05)
Mockup clicável: https://claude.ai/artifact/MwwFa4AtTrPDzK1zmZisfw (11 ecrãs, 360x800). Implementar em Flutter seguindo-o ecrã a ecrã.

### Como a app se apresenta (aprovado)
- 1.ª vez: Abertura → Onboarding → Sobre ti → Início.
- Depois: Abertura (1–2 s, com o provérbio do dia) → Início. Se o PIN estiver ligado no Perfil: Abertura → PIN → Início.
- Guardar no telemóvel um sinal "perfil criado". Sem ele, mostrar o Onboarding; com ele, nunca mais. As perguntas pessoais NÃO se repetem a cada entrada.
- "Começar →" do Onboarding vai para Sobre ti (não para o Check-in).
- Persistência: precisa de `shared_preferences` (ou equivalente), que exige o Modo de Programador do Windows activo — pedir ao utilizador para o ligar.

### Ecrãs
1. Onboarding (já existe).
2. Início (novo): "Bom dia, [nome]", avatar com inicial → Perfil; cartão "Como te sentes hoje?" com os 5 humores (tocar → Check-in); cartão "Sabedoria dos mais velhos" (provérbio do dia + sentido, etiqueta "provisório"); "Esta semana" (7 pontos com a cor do humor de cada dia) → O teu caminho; link laranja "Precisas de falar com alguém?" → Apoio. Sem barra de navegação inferior.
3. Check-in, 4. Conselho do dia (com botão "Marcar como feita" na prática do dia), 5. O teu caminho (gráfico Semana/Mês, check-ins recentes), 6. Perfil (lembrete diário com hora, proteger com PIN, "Contactos de apoio" → Apoio).
7. Apoio (novo, abre-se a qualquer momento): cabeçalho com padrão de capulana A; "A tua pessoa de confiança" (escolher contacto → botão Ligar); Linha Fala Criança 116 (ligar/SMS; gratuita, crianças e jovens); Emergência 117 (médica), 119 (polícia), 198 (bombeiros); "Unidade sanitária" (há saúde mental em todos os distritos). Confirmar números com fonte oficial antes de publicar.
A. Abertura: logo + "Tiyiselani" + slogan ao centro e, por baixo, o slogan secundário em itálico "Seja paciente. / Cada processo tem o seu tempo.", provérbio do dia em baixo, padrão de capulana B no fundo.
B. Sobre ti (só 1.ª vez): "Como queres ser chamado?" (opcional); fase da vida: Jovem (até 17) / Adulto (18–59) / Mais velho (60+); tratamento "tu"/"você" (pré-escolhe "você" para Mais velho, editável); se Jovem, nota sobre a Linha Fala Criança; "Estes dados ficam só neste telemóvel"; Continuar / Saltar por agora. Guardar faixa etária, nunca a data de nascimento. Tudo editável no Perfil.
C. PIN (só com PIN ligado): "Olá de novo, [nome]", 4 pontos, teclado numérico, "Entrar".
9. Sobre o Tiyiselani (aberto a partir do Perfil; ecrã com scroll): texto final do autor no mockup (ecrã "Sobre"). Secções: O que é; Significado do nome — Tiyiselani, expressão changana que significa «Seja paciente» (confirmado pelo utilizador); "Cada processo tem o seu tempo. Seja paciente consigo."; A nossa missão; O que encontrará (Check-in, Conselho do dia, O teu caminho, Contactos de apoio, Reflexões "em breve"); Privacidade (dados só no telemóvel); Nota importante (não substitui acompanhamento psicológico) → Apoio; Sobre o desenvolvimento (Desenvolvido por Xavier Jamal Ilacinho, Bem-estar e Desenvolvimento Pessoal, Android, 1.0.0); Enviar uma sugestão; rodapé "Tiyiselani – Seja paciente. Cada processo tem o seu tempo." / "Feito em Moçambique · Xavier Ilacinho" / "© 2026 Tiyiselani. Todos os direitos reservados." Este ecrã usa "você" (tom institucional). Dizer "o Tiyiselani" (masculino) em toda a app.

### Estilo
- Letra Nunito (substitui Roboto).
- Ícones desenhados em vez de emojis (os emojis mudam de telemóvel para telemóvel).
- Cor por humor (check-in, conselho, histórico): Muito bem `#6EDC5F`, Bem `#B5E36B`, Normal `#D8CFB8`, Triste `#8AB8F2`, Muito mal `#FFAB40`. Laranja `#FFAB40` também para tudo o que é apoio.
- Padrões de capulana (originais, em vector, até haver fotografias reais): A losangos (laranja `#E8862A`, preto, verde, pontos creme); B ondas (verde-escuro `#0F3F3B`, lima, pontos laranja); C folhas (preto, verde, círculos areia).
- Tratamento "tu"/"você" vem da escolha em Sobre ti; os textos da app devem respeitá-la.

### Provérbios provisórios (inventados em português, NÃO tradicionais; substituir pelos dos mais velhos, em Xichangana + tradução)
Seg "Devagar se pila o milho, e a farinha sai fina." (paciência) · Ter "Ninguém atravessa o rio sozinho quando a corrente é forte." (pedir ajuda) · Qua "A árvore não se envergonha das folhas que caem." (dias maus fazem parte) · Qui "A chuva de hoje é a água que bebes amanhã." (dificuldades dão frutos) · Sex "Quem escuta os mais velhos não se perde no caminho." · Sáb "Um só dedo não apanha o feijão." (juntos) · Dom "O sol volta sempre, mesmo depois da noite mais longa." (esperança)
