import 'package:flutter/material.dart';

import 'cores.dart';

/// Família de letra incluída em assets/fonts (licença OFL).
const letraTiyiselani = 'Nunito';

/// Tema escuro do Tiyiselani.
ThemeData temaTiyiselani() {
  final base = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    fontFamily: letraTiyiselani,
    scaffoldBackgroundColor: Cores.fundo,
    colorScheme: const ColorScheme.dark(
      primary: Cores.verde,
      onPrimary: Color(0xFF0B1A08),
      secondary: Cores.alerta,
      surface: Cores.superficie,
      onSurface: Cores.texto,
    ),
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: Cores.texto,
      displayColor: Cores.texto,
      fontFamily: letraTiyiselani,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Cores.verdeBotao,
        foregroundColor: Cores.texto,
        disabledBackgroundColor: Colors.white12,
        disabledForegroundColor: Colors.white38,
        minimumSize: const Size.fromHeight(52),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(
          fontFamily: letraTiyiselani,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Cores.texto,
        minimumSize: const Size.fromHeight(46),
        shape: const StadiumBorder(),
        side: const BorderSide(color: Color(0x59FFFFFF)),
        textStyle: const TextStyle(
          fontFamily: letraTiyiselani,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Cores.verde,
        textStyle: const TextStyle(
          fontFamily: letraTiyiselani,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Cores.cartao,
      hintStyle: const TextStyle(color: Cores.textoSuave),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Cores.borda),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0x33FFFFFF)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Cores.verde, width: 1.5),
      ),
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Cores.verde,
      selectionColor: Color(0x556EDC5F),
      selectionHandleColor: Cores.verde,
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: Cores.superficie,
      contentTextStyle: TextStyle(fontFamily: letraTiyiselani, color: Cores.texto),
      behavior: SnackBarBehavior.floating,
    ),
    dialogTheme: const DialogThemeData(backgroundColor: Cores.superficie),
  );
}
