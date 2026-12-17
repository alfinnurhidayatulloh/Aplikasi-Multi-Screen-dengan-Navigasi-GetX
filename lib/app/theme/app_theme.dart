import 'package:flutter/material.dart';

/// Custom color tokens for NEXORA supporting both Dark Minimalist and Light modes.
@immutable
class NexoraPalette extends ThemeExtension<NexoraPalette> {
  const NexoraPalette({
    required this.background,
    required this.surface,
    required this.card,
    required this.cardElevated,
    required this.border,
    required this.primary,
    required this.secondary,
    required this.textPrimary,
    required this.textSecondary,
  });

  final Color background;
  final Color surface;
  final Color card;
  final Color cardElevated;
  final Color border;
  final Color primary;
  final Color secondary;
  final Color textPrimary;
  final Color textSecondary;

  static const dark = NexoraPalette(
    background: Color(0xFF0B0B0F),
    surface: Color(0xFF111118),
    card: Color(0xFF17171F),
    cardElevated: Color(0xFF1E1E28),
    border: Color(0xFF272734),
    primary: Color(0xFF9D6BFF),
    secondary: Color(0xFF5B9DFF),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFF92929F),
  );

  static const light = NexoraPalette(
    background: Color(0xFFF4F5FA),
    surface: Color(0xFFECEEF6),
    card: Color(0xFFFFFFFF),
    cardElevated: Color(0xFFF9FAFD),
    border: Color(0xFFE0E3EF),
    primary: Color(0xFF834BFF),
    secondary: Color(0xFF3E82F7),
    textPrimary: Color(0xFF11121A),
    textSecondary: Color(0xFF64667A),
  );

  LinearGradient get brandGradient => LinearGradient(
        colors: [primary, secondary],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  @override
  NexoraPalette copyWith({
    Color? background,
    Color? surface,
    Color? card,
    Color? cardElevated,
    Color? border,
    Color? primary,
    Color? secondary,
    Color? textPrimary,
    Color? textSecondary,
  }) {
    return NexoraPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      cardElevated: cardElevated ?? this.cardElevated,
      border: border ?? this.border,
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
    );
  }

  @override
  NexoraPalette lerp(ThemeExtension<NexoraPalette>? other, double t) {
    if (other is! NexoraPalette) return this;
    return NexoraPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardElevated: Color.lerp(cardElevated, other.cardElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
    );
  }
}

/// Application theme definitions for NEXORA.
class AppTheme {
  static const Color primaryColor = Color(0xFF9D6BFF);
  static const Color secondaryColor = Color(0xFF5B9DFF);
  static const Color darkBackground = Color(0xFF0B0B0F);
  static const Color darkCard = Color(0xFF17171F);

  static ThemeData get darkTheme => _buildTheme(
        brightness: Brightness.dark,
        palette: NexoraPalette.dark,
      );

  static ThemeData get lightTheme => _buildTheme(
        brightness: Brightness.light,
        palette: NexoraPalette.light,
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required NexoraPalette palette,
  }) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: palette.primary,
      onPrimary: Colors.white,
      secondary: palette.secondary,
      onSecondary: Colors.white,
      error: const Color(0xFFFF5C7C),
      onError: Colors.white,
      surface: palette.card,
      onSurface: palette.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: palette.background,
      cardColor: palette.card,
      dividerColor: palette.border,
      extensions: [palette],
      appBarTheme: AppBarTheme(
        backgroundColor: palette.background,
        foregroundColor: palette.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: palette.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: palette.border, width: 1),
        ),
      ),
      textTheme: TextTheme(
        displaySmall: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.9,
          color: palette.textPrimary,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.6,
          color: palette.textPrimary,
        ),
        titleLarge: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: palette.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.1,
          color: palette.textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          height: 1.5,
          color: palette.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.45,
          color: palette.textSecondary,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.card,
        hintStyle: TextStyle(color: palette.textSecondary, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: palette.primary, width: 1.5),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return palette.textSecondary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return palette.primary;
          return palette.surface;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.transparent;
          return palette.border;
        }),
      ),
    );
  }
}

extension NexoraThemeContext on BuildContext {
  NexoraPalette get nexora =>
      Theme.of(this).extension<NexoraPalette>() ?? NexoraPalette.dark;
}
