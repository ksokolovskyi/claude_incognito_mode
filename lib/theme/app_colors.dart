import 'package:flutter/material.dart';

enum AppColors {
  light(
    background: Color(0xFFFFFFFF),
    logo: Color(0xFFD56B4E),
    composerTint: Color(0x99FFFFFF),
    glassGlow: Color(0x1A000000),
    glassShadows: [
      BoxShadow(
        color: Color(0x12000000),
        offset: Offset(0, 2),
        blurRadius: 12,
      ),
    ],
    control: Color(0xFFF5F5F5),
    controlProminent: Color(0xFF181818),
    tabSelected: Color(0xFFF0F0F0),
    icon: Color(0xFF101010),
    iconMuted: Color(0xFF656565),
    iconOnProminent: Color(0xFFFFFFFF),
    ghost: Color(0xFF191919),
    textDefault: Color(0xFF101010),
    textGreeting: Color(0xFF262626),
    textMuted: Color(0xFF535353),
    textPlaceholder: Color(0xFF686868),
  ),
  dark(
    background: Color(0xFF181818),
    logo: Color(0xFFD56B4E),
    composerTint: Color(0x99000000),
    glassGlow: Color(0x4AFFFFFF),
    glassShadows: [],
    control: Color(0xFF252525),
    controlProminent: Color(0xFFEDEDED),
    tabSelected: Color(0xFF252525),
    icon: Color(0xFFFFFFFF),
    iconMuted: Color(0xFF7C7C7C),
    iconOnProminent: Color(0xFF000000),
    ghost: Color(0xFFEDEDED),
    textDefault: Color(0xFFF6F6F6),
    textGreeting: Color(0xFFC5C5C5),
    textMuted: Color(0xFF969696),
    textPlaceholder: Color(0xFF909090),
  );

  new({
    required this.background,
    required this.logo,
    required this.composerTint,
    required this.glassGlow,
    required this.glassShadows,
    required this.control,
    required this.controlProminent,
    required this.tabSelected,
    required this.icon,
    required this.iconMuted,
    required this.iconOnProminent,
    required this.ghost,
    required this.textDefault,
    required this.textGreeting,
    required this.textMuted,
    required this.textPlaceholder,
  });

  /// The colors for the brightness of the closest [Theme].
  static AppColors of(BuildContext context) {
    return switch (Theme.brightnessOf(context)) {
      Brightness.light => light,
      Brightness.dark => dark,
    };
  }

  final Color background;

  final Color logo;

  final Color composerTint;

  final Color glassGlow;

  final List<BoxShadow> glassShadows;

  final Color control;

  final Color controlProminent;

  final Color tabSelected;

  final Color icon;

  final Color iconMuted;

  final Color iconOnProminent;

  final Color ghost;

  final Color textDefault;

  final Color textGreeting;

  final Color textMuted;

  final Color textPlaceholder;
}
