import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mvvm_template/core/colors/app_colors.dart';
import 'package:mvvm_template/core/theme/text_theme.dart';

class AppTheme {
  const AppTheme();

  Brightness get brightness => Brightness.light;
  Color get scaffoldColor => AppColors.whiteColor;
  Color get surfaceColor => AppColors.whiteColor;
  Color get onSurface => AppColors.textColor;
  Color get primaryColor => AppColors.primaryColor;
  Color get borderColor => AppColors.borderColor;
  Color get iconColor => AppColors.textColor;

  TextTheme get textTheme => _whiteColorContentTextTheme;

  static final TextTheme _whiteColorContentTextTheme =
      TextTheme(
        displayLarge: ContentTextStyle.display1,
        displayMedium: ContentTextStyle.display2,
        displaySmall: ContentTextStyle.headline1,
        headlineLarge: ContentTextStyle.headline2,
        headlineMedium: ContentTextStyle.headline3,
        headlineSmall: ContentTextStyle.headline4,
        titleLarge: ContentTextStyle.headline5,
        titleMedium: ContentTextStyle.subtitle1,
        titleSmall: ContentTextStyle.subtitle2,
        bodyLarge: ContentTextStyle.bodyText1,
        bodyMedium: ContentTextStyle.bodyText2,
        labelLarge: ContentTextStyle.button,
        bodySmall: ContentTextStyle.caption,
        labelSmall: ContentTextStyle.overline,
      ).apply(
        bodyColor: AppColors.textColor,
        displayColor: AppColors.textColor,
        decorationColor: AppColors.textColor,
      );

  static final TextTheme uiTextTheme =
      TextTheme(
        displayLarge: UITextStyle.display3,
        displayMedium: UITextStyle.display2,
        displaySmall: UITextStyle.headline1,
        headlineLarge: UITextStyle.headline2,
        headlineMedium: UITextStyle.headline3,
        headlineSmall: UITextStyle.headline4,
        titleLarge: UITextStyle.headline5,
        titleMedium: UITextStyle.subtitle1,
        titleSmall: UITextStyle.subtitle2,
        bodyLarge: UITextStyle.bodyText1,
        bodyMedium: UITextStyle.bodyText2,
        labelLarge: UITextStyle.button,
        bodySmall: UITextStyle.caption,
        labelSmall: UITextStyle.overline,
      ).apply(
        bodyColor: AppColors.textColor,
        displayColor: AppColors.textColor,
        decorationColor: AppColors.textColor,
      );

  ThemeData get theme {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: primaryColor,
      onPrimary: AppColors.whiteColor,
      primaryContainer: AppColors.orangeColor,
      onPrimaryContainer: AppColors.textColor,
      secondary: AppColors.orangeColor,
      onSecondary: AppColors.textColor,
      secondaryContainer: const Color(0xFFE8F1FC),
      onSecondaryContainer: AppColors.textColor,
      tertiary: AppColors.successColor,
      onTertiary: AppColors.textColor,
      tertiaryContainer: AppColors.successColor,
      onTertiaryContainer: AppColors.textColor,
      error: AppColors.dangerColor,
      onError: AppColors.whiteColor,
      errorContainer: AppColors.dangerColor,
      onErrorContainer: AppColors.dangerColor,
      surface: surfaceColor,
      onSurface: onSurface,
      surfaceContainerHighest: AppColors.whiteColor,
      onSurfaceVariant: AppColors.textColor2,
      outline: borderColor,
      outlineVariant: AppColors.textColor2,
      shadow: Colors.black12,
      scrim: Colors.black26,
      inverseSurface: AppColors.blackColor,
      onInverseSurface: AppColors.textColor,
      inversePrimary: AppColors.orangeColor,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldColor,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scaffoldColor,
        surfaceTintColor: scaffoldColor,
        foregroundColor: onSurface,
        iconTheme: IconThemeData(color: iconColor),
        titleTextStyle: textTheme.titleLarge?.copyWith(color: onSurface),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      ),
      iconTheme: IconThemeData(color: iconColor, size: 22),
      cardTheme: CardThemeData(
        color: surfaceColor,
        surfaceTintColor: surfaceColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: borderColor),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: borderColor,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        hintStyle: const TextStyle(color: AppColors.textColor, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: primaryColor, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: AppColors.dangerColor),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: AppColors.whiteColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: ContentTextStyle.button,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: onSurface,
          side: BorderSide(color: borderColor),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: ContentTextStyle.button,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          textStyle: ContentTextStyle.button,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) return primaryColor;
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(AppColors.whiteColor),
        side: const BorderSide(color: AppColors.borderColor, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected)
              ? AppColors.whiteColor
              : AppColors.primaryColor;
        }),
        trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected)
              ? primaryColor
              : AppColors.whiteColor;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected)
              ? primaryColor
              : AppColors.whiteColor;
        }),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scaffoldColor,
        surfaceTintColor: scaffoldColor,
        showDragHandle: true,
        dragHandleColor: AppColors.textColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scaffoldColor,
        surfaceTintColor: scaffoldColor,
        indicatorColor: AppColors.orangeColor.withAlpha(80),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
          (states) => states.contains(WidgetState.selected)
              ? TextStyle(
                  color: primaryColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                )
              : const TextStyle(
                  color: AppColors.textColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                ),
        ),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
          (states) => states.contains(WidgetState.selected)
              ? IconThemeData(color: primaryColor, size: 22)
              : const IconThemeData(color: AppColors.textColor, size: 22),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.borderColor,
        selectedColor: AppColors.orangeColor.withAlpha(80),
        disabledColor: AppColors.borderColor,
        labelStyle: ContentTextStyle.caption.copyWith(color: onSurface),
        side: BorderSide(color: borderColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
      listTileTheme: ListTileThemeData(
        tileColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        titleTextStyle: textTheme.bodyMedium?.copyWith(color: onSurface),
        subtitleTextStyle: textTheme.bodySmall?.copyWith(
          color: AppColors.textColor,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scaffoldColor,
        surfaceTintColor: scaffoldColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        titleTextStyle: textTheme.titleLarge?.copyWith(color: onSurface),
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: onSurface),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: scaffoldColor,
        surfaceTintColor: scaffoldColor,
        elevation: 2,
        shadowColor: AppColors.shadowColorDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: borderColor),
        ),
        textStyle: textTheme.bodyMedium?.copyWith(color: onSurface),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppColors.textColor,
          borderRadius: BorderRadius.circular(4),
        ),
        textStyle: ContentTextStyle.caption.copyWith(
          color: AppColors.whiteColor,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.blackColor,
        contentTextStyle: ContentTextStyle.bodyText2.copyWith(
          color: AppColors.textColor,
        ),
        actionTextColor: AppColors.orangeColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

class AppDarkTheme extends AppTheme {
  const AppDarkTheme();

  @override
  Brightness get brightness => Brightness.dark;

  @override
  Color get scaffoldColor => AppColors.blackColor;

  @override
  Color get surfaceColor => AppColors.containerColorDark;

  @override
  Color get onSurface => AppColors.textColor2;

  @override
  Color get primaryColor => AppColors.primaryColor;

  @override
  Color get borderColor => AppColors.borderColorDark;

  @override
  Color get iconColor => AppColors.textColor2;

  @override
  TextTheme get textTheme => AppTheme._whiteColorContentTextTheme.apply(
    bodyColor: AppColors.textColor,
    displayColor: AppColors.textColor,
    decorationColor: AppColors.textColor,
  );

  @override
  ThemeData get theme {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: primaryColor,
      onPrimary: AppColors.whiteColor,
      primaryContainer: const Color(0xFF1A3A5C),
      onPrimaryContainer: AppColors.orangeColor,
      secondary: AppColors.orangeColor,
      onSecondary: AppColors.blackColor,
      secondaryContainer: const Color(0xFF1A3A5C),
      onSecondaryContainer: AppColors.orangeColor,
      tertiary: const Color(0xFF2D4A3E),
      onTertiary: AppColors.textColor,
      tertiaryContainer: const Color(0xFF2D4A3E),
      onTertiaryContainer: AppColors.textColor,
      error: AppColors.dangerColor,
      onError: AppColors.whiteColor,
      errorContainer: const Color(0xFF3D1A1A),
      onErrorContainer: AppColors.dangerColor,
      surface: surfaceColor,
      onSurface: onSurface,
      surfaceContainerHighest: AppColors.containerColorDark,
      onSurfaceVariant: AppColors.textColor,
      outline: borderColor,
      outlineVariant: const Color(0xFF2A2A2A),
      shadow: Colors.black45,
      scrim: Colors.black54,
      inverseSurface: AppColors.whiteColor,
      onInverseSurface: AppColors.textColor,
      inversePrimary: primaryColor,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldColor,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scaffoldColor,
        surfaceTintColor: scaffoldColor,
        foregroundColor: onSurface,
        iconTheme: IconThemeData(color: iconColor),
        titleTextStyle: textTheme.titleLarge?.copyWith(color: onSurface),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
      ),
      iconTheme: IconThemeData(color: iconColor, size: 22),
      cardTheme: CardThemeData(
        color: surfaceColor,
        surfaceTintColor: surfaceColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: borderColor),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: borderColor,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.containerColorDark,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        hintStyle: const TextStyle(color: AppColors.textColor, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: primaryColor, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: AppColors.dangerColor),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: AppColors.whiteColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: ContentTextStyle.button,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: onSurface,
          side: BorderSide(color: borderColor),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: ContentTextStyle.button,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.orangeColor,
          textStyle: ContentTextStyle.button,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) return primaryColor;
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(AppColors.whiteColor),
        side: const BorderSide(color: AppColors.borderColorDark, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected)
              ? AppColors.whiteColor
              : AppColors.textColor;
        }),
        trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected)
              ? primaryColor
              : AppColors.containerColorDark;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected)
              ? primaryColor
              : AppColors.borderColorDark;
        }),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surfaceColor,
        surfaceTintColor: surfaceColor,
        modalBackgroundColor: surfaceColor,
        showDragHandle: true,
        dragHandleColor: AppColors.borderColorDark,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surfaceColor,
        surfaceTintColor: surfaceColor,
        indicatorColor: primaryColor.withAlpha(50),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
          (states) => states.contains(WidgetState.selected)
              ? TextStyle(
                  color: primaryColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                )
              : const TextStyle(
                  color: AppColors.textColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                ),
        ),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
          (states) => states.contains(WidgetState.selected)
              ? IconThemeData(color: primaryColor, size: 22)
              : const IconThemeData(color: AppColors.textColor, size: 22),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.containerColorDark,
        selectedColor: primaryColor.withAlpha(50),
        disabledColor: AppColors.borderColorDark,
        labelStyle: ContentTextStyle.caption.copyWith(color: onSurface),
        side: BorderSide(color: borderColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
      listTileTheme: ListTileThemeData(
        tileColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        titleTextStyle: textTheme.bodyMedium?.copyWith(color: onSurface),
        subtitleTextStyle: textTheme.bodySmall?.copyWith(
          color: AppColors.textColor,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceColor,
        surfaceTintColor: surfaceColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        titleTextStyle: textTheme.titleLarge?.copyWith(color: onSurface),
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: onSurface),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: surfaceColor,
        surfaceTintColor: surfaceColor,
        elevation: 2,
        shadowColor: Colors.black45,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: borderColor),
        ),
        textStyle: textTheme.bodyMedium?.copyWith(color: onSurface),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppColors.containerColorDark,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: borderColor),
        ),
        textStyle: ContentTextStyle.caption.copyWith(
          color: AppColors.textColor,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.containerColorDark,
        contentTextStyle: ContentTextStyle.bodyText2.copyWith(
          color: AppColors.textColor,
        ),
        actionTextColor: AppColors.orangeColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

class SystemUiOverlayTheme {
  const SystemUiOverlayTheme();

  static const SystemUiOverlayStyle iOSwhiteColorSystemBarTheme =
      SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      );

  static const SystemUiOverlayStyle iOSDarkSystemBarTheme =
      SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      );

  static const SystemUiOverlayStyle androidwhiteColorSystemBarTheme =
      SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.blackColor,
        systemNavigationBarIconBrightness: Brightness.light,
      );

  static const SystemUiOverlayStyle androidDarkSystemBarTheme =
      SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.blackColor,
        systemNavigationBarIconBrightness: Brightness.light,
      );

  static Future<void> setPortraitOrientation() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }
}
