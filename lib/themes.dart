import 'package:material_ui/material_ui.dart';
import 'colors.dart';

class AppThemes {
  static ThemeData get light {
    return ThemeData(
      fontFamily: 'Poppins',
      primaryColor: Appcolors.primary,
      dividerColor: Appcolors.secondary,
      scaffoldBackgroundColor: Appcolors.white,
      colorScheme: ColorScheme.light(secondary: Appcolors.secondary!),
      appBarTheme: AppBarThemeData(
        centerTitle: false,
        backgroundColor: Appcolors.white,
        titleSpacing: 24,
        foregroundColor: Appcolors.primary,
        surfaceTintColor: Appcolors.white,
      ),
      checkboxTheme: CheckboxThemeData(
        side: BorderSide(color: Appcolors.secondary!),
        fillColor: WidgetStateProperty.fromMap({
          WidgetState.selected: Appcolors.primary,
        }),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(4),
        ),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      dividerTheme: DividerThemeData(color: Appcolors.secondary, thickness: 1),
      textTheme: textTheme,
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: Appcolors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Appcolors.secondary!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Appcolors.secondary!),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Appcolors.secondary!.withValues(alpha: .7),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Appcolors.primary),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Appcolors.danger),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Appcolors.danger),
        ),
        outlineBorder: BorderSide(color: Appcolors.secondary!),
        hintStyle: textTheme.bodyMedium,
        errorStyle: textTheme.bodyMedium?.copyWith(color: Appcolors.danger),
        labelStyle: textTheme.bodyMedium,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: Appcolors.primary,
          foregroundColor: Appcolors.white,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          textStyle: textTheme.titleMedium,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: BorderSide(color: Appcolors.primary),
          foregroundColor: Appcolors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          textStyle: textTheme.titleMedium,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 8,
        backgroundColor: Appcolors.white,
        selectedItemColor: Appcolors.primary,
        unselectedItemColor: Appcolors.secondary,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  static TextTheme get textTheme {
    return TextTheme(
      bodyLarge: TextStyle(
        color: Appcolors.black,
        fontSize: 16,
        fontFamily: 'Poppins',
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Appcolors.black,
        fontFamily: 'Poppins',
      ),
      bodySmall: TextStyle(
        fontSize: 10,
        color: Appcolors.secondary,
        fontFamily: 'Poppins',
      ),
      headlineLarge: TextStyle(
        color: Appcolors.black,
        fontWeight: FontWeight.w600,
        fontSize: 32,
        fontFamily: 'Poppins',
      ),
      headlineMedium: TextStyle(
        color: Appcolors.black,
        fontWeight: FontWeight.w600,
        fontSize: 28,
        fontFamily: 'Poppins',
      ),
      headlineSmall: TextStyle(
        color: Appcolors.black,
        fontWeight: FontWeight.w600,
        fontSize: 26,
        fontFamily: 'Poppins',
      ),
      titleLarge: TextStyle(
        color: Appcolors.black,
        fontWeight: FontWeight.w600,
        fontSize: 22,
        fontFamily: 'Poppins',
      ),
      titleMedium: TextStyle(
        color: Appcolors.black,
        fontWeight: FontWeight.w600,
        fontSize: 16,
        fontFamily: 'Poppins',
      ),
      labelLarge: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: Appcolors.secondary,
        fontFamily: 'Poppins',
      ),
      labelSmall: TextStyle(
        fontSize: 8,
        fontWeight: FontWeight.normal,
        color: Appcolors.black,
        fontFamily: 'Poppins',
      ),
    );
  }
}