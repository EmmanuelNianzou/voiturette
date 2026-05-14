import 'package:flutter/material.dart';
import 'package:joy_commander/styles/colors.dart';
import 'package:joy_commander/styles/styles.dart';

class JoyCommanderTheme{

  static ThemeData dark = ThemeData(
    canvasColor: Colors.transparent,
    fontFamily: 'Product Sans',
    scaffoldBackgroundColor: JoyCommanderColors.darkScaffoldBackground,
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: JoyCommanderColors.darkSeedColor,
      primary: JoyCommanderColors.darkPrimary,
      secondary: JoyCommanderColors.darkSecondary,
      tertiary: JoyCommanderColors.darkTertiary,
      // ignore: deprecated_member_use
      background: JoyCommanderColors.darkBackground,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: JoyCommanderColors.lightSecondary,
        shape: const StadiumBorder(),
        elevation: 0,
        shadowColor: Colors.transparent,
        foregroundColor: Colors.white,
        textStyle: JoyCommanderStyles.elevatedButtonTextStyle.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: JoyCommanderStyles.smallSize,
          fontFamily: 'Product Sans',
        )
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: JoyCommanderStyles.headlineLarge,
      headlineMedium: JoyCommanderStyles.headlineMedium,
      labelLarge: JoyCommanderStyles.labelLarge,
      labelMedium: JoyCommanderStyles.labelMedium,
      displayMedium: JoyCommanderStyles.labelMedium.copyWith(
        color: Colors.white,
      )
    ),
    iconTheme: const IconThemeData(
      size: JoyCommanderStyles.mediumIconSize,
      color: JoyCommanderColors.lightSecondary
    ),
  );
    
  static ThemeData light = ThemeData(
    canvasColor: Colors.transparent,
    fontFamily: 'Product Sans',
    scaffoldBackgroundColor: JoyCommanderColors.lightScaffoldBackground,
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.light,
      seedColor: JoyCommanderColors.lightSeedColor,
      primary: JoyCommanderColors.lightPrimary,
      secondary: JoyCommanderColors.lightSecondary,
      tertiary: JoyCommanderColors.lightTertiary,
      // ignore: deprecated_member_use
      background: JoyCommanderColors.lightBackground,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: JoyCommanderColors.lightSecondary,
        shape: const StadiumBorder(),
        elevation: 0,
        foregroundColor: Colors.white,
        padding: JoyCommanderStyles.mediumPadding,
        shadowColor: Colors.transparent,
        textStyle: JoyCommanderStyles.elevatedButtonTextStyle.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: JoyCommanderStyles.smallSize,
          fontFamily: 'Product Sans',
        )
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: JoyCommanderStyles.headlineLarge,
      headlineMedium: JoyCommanderStyles.headlineMedium,
      labelLarge: JoyCommanderStyles.labelLarge,
      labelMedium: JoyCommanderStyles.labelMedium,
      displayMedium: JoyCommanderStyles.labelMedium.copyWith(
        color: Colors.black,
      )
    ),
    iconTheme: const IconThemeData(
      size: JoyCommanderStyles.mediumIconSize,
      color: JoyCommanderColors.lightSecondary
    ),
  );
}