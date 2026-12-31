import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class VibeColors {
  VibeColors._();

  static const Color obsidian = Color(0xFF0A0808);
  static const Color obsidianSoft = Color(0xFF120E0D);
  static const Color cardDark = Color(0xFF151110);
  static const Color cardDarkElevated = Color(0xFF1C1614);

  static const Color cream = Color(0xFFF7F2EC);
  static const Color creamSoft = Color(0xFFFAF7F3);
  static const Color white = Color(0xFFFFFFFF);

  static const Color crimson = Color(0xFFC81E24);
  static const Color crimsonBright = Color(0xFFE53030);
  static const Color crimsonDark = Color(0xFF8B0E14);

  static const Color gold = Color(0xFFD8B06A);
  static const Color goldBright = Color(0xFFEDD08F);
  static const Color goldMuted = Color(0xFFA9864B);
  static const Color goldBorder = Color(0x66C99E54);
  static const Color goldHairline = Color(0x33D8B06A);

  static const Color whatsappLight = Color(0xFF2CC84E);
  static const Color whatsappDark = Color(0xFF1A9638);

  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFD8CFC6);
  static const Color textMutedDark = Color(0xFFA2978D);

  static const Color textPrimaryLight = Color(0xFF181412);
  static const Color textSecondaryLight = Color(0xFF5D544E);
  static const Color textMutedLight = Color(0xFF8A7F78);

  static const LinearGradient crimsonGradient = LinearGradient(
    colors: [Color(0xFFE02B2B), Color(0xFFB3141A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient activeTabGradient = LinearGradient(
    colors: [Color(0xFFC71D23), Color(0xFF9C171B), Color(0xFFB87F39)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient whatsappGradient = LinearGradient(
    colors: [whatsappLight, whatsappDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFF0D492), Color(0xFFC79B4B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class VibeText {
  VibeText._();

  static TextStyle serif({
    double size = 32,
    FontWeight weight = FontWeight.w600,
    Color color = VibeColors.textPrimaryDark,
    FontStyle fontStyle = FontStyle.normal,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.playfairDisplay(
      fontSize: size,
      fontWeight: weight,
      color: color,
      fontStyle: fontStyle,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle script({
    double size = 44,
    Color color = VibeColors.crimsonBright,
    FontWeight weight = FontWeight.w400,
    double? height,
  }) {
    return GoogleFonts.greatVibes(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  static TextStyle body({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = VibeColors.textSecondaryDark,
    double? height,
    double? letterSpacing,
    FontStyle fontStyle = FontStyle.normal,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      fontStyle: fontStyle,
    );
  }
}

ThemeData buildVibeTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: VibeColors.obsidian,
    colorScheme: const ColorScheme.dark(
      primary: VibeColors.crimson,
      secondary: VibeColors.gold,
      surface: VibeColors.cardDark,
      onPrimary: Colors.white,
      onSecondary: VibeColors.obsidian,
      onSurface: Colors.white,
    ),
    fontFamily: GoogleFonts.poppins().fontFamily,
  );
}
