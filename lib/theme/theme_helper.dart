import 'package:flutter/material.dart';

String _appTheme = "lightCode";
LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

/// Helper class for managing themes and colors.

// ignore_for_file: must_be_immutable
class ThemeHelper {
  // A map of custom color themes supported by the app
  Map<String, LightCodeColors> _supportedCustomColor = {
    'lightCode': LightCodeColors()
  };

  // A map of color schemes supported by the app
  Map<String, ColorScheme> _supportedColorScheme = {
    'lightCode': ColorSchemes.lightCodeColorScheme
  };

  /// Changes the app theme to [_newTheme].
  void changeTheme(String _newTheme) {
    _appTheme = _newTheme;
  }

  /// Returns the lightCode colors for the current theme.
  LightCodeColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? LightCodeColors();
  }

  /// Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
    );
  }

  /// Returns the lightCode colors for the current theme.
  LightCodeColors themeColor() => _getThemeColors();

  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();
}

class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light();
}

class LightCodeColors {
  // App Colors
  Color get blue_gray_800 => Color(0xFF374151);
  Color get gray_900 => Color(0xFF111827);
  Color get blue_gray_300 => Color(0xFF9CA3AF);
  Color get gray_100 => Color(0xFFF3F4F6);
  Color get white_A700 => Color(0xFFFFFFFF);
  Color get black_900_0c => Color(0x0C000000);
  Color get green_700 => Color(0xFF16A34A);
  Color get gray_200 => Color(0xFFE5E7EB);
  Color get green_50 => Color(0xFFDCFCE7);
  Color get blue_900 => Color(0xFF1E40AF);
  Color get blue_50 => Color(0xFFDBEAFE);
  Color get gray_600 => Color(0xFF6B7280);
  Color get gray_50 => Color(0xFFF9FAFB);
  Color get blue_800 => Color(0xFF1D4ED8);
  Color get blue_100 => Color(0xFFBFDBFE);
  Color get gray_100_01 => Color(0xFFEFF6FF);
  Color get blue_gray_700 => Color(0xFF4B5563);
  Color get orange_800 => Color(0xFFD97706);
  Color get deep_orange_900 => Color(0xFF92400E);
  Color get deep_orange_900_01 => Color(0xFFB45309);
  Color get amber_200 => Color(0xFFFDE68A);
  Color get yellow_50 => Color(0xFFFFFBEB);
  Color get blue_gray_100 => Color(0xFFCED4DA);
  Color get blue_gray_900 => Color(0xFF1F2937);
  Color get red_500 => Color(0xFFEF4444);
  Color get blue_gray_200 => Color(0xFFADAEBC);
  Color get green_A700 => Color(0xFF22C55E);
  Color get green_900 => Color(0xFF166534);
  Color get red_300 => Color(0xFFF87171);
  Color get lime_900 => Color(0xFF854D0E);
  Color get yellow_100 => Color(0xFFFEF9C3);
  Color get gray_900_01 => Color(0xFF1E1E1E);

  // Additional Colors
  Color get transparentCustom => Colors.transparent;
  Color get whiteCustom => Colors.white;
  Color get greyCustom => Colors.grey;
  Color get blackCustom => Colors.black;
  Color get redCustom => Colors.red;
  Color get colorCCFFFF => Color(0xCCFFFFFF);

  // Color Shades - Each shade has its own dedicated constant
  Color get grey200 => Colors.grey.shade200;
  Color get grey100 => Colors.grey.shade100;
}
