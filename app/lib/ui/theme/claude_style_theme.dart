import 'package:flutter/material.dart';

import 'accent.dart';
import 'palette.dart';
import 'semantic_colors.dart';
import 'shapes.dart';
import 'surfaces.dart';
import 'typography.dart';

/// Exact Claude Code theme tokens ported from @Nwflower/dsh-claude-style.
/// Injected into the stock dsh-go theme builder so all features remain untouched.
class ClaudeTokens {
  static const accent = Color(0xFFD97757);
  static const accentHover = Color(0xFFEB9170);
  static const linkDark = Color(0xFF8AB4F8);
  static const linkLight = Color(0xFF184F95);

  static const bgDark = Color(0xFF191919);
  static const surface1Dark = Color(0xFF212121);
  static const surface2Dark = Color(0xFF282828);
  static const surface3Dark = Color(0xFF323232);
  static const cardDark = Color(0xFF232323);
  static const sidebarDark = Color(0xFF1F1F1F);
  static const inputDark = Color(0xFF141414);
  static const inkDark = Color(0xFFFDFDFD);
  static const ink2Dark = Color(0xFFBEB6B8);
  static const ink3Dark = Color(0xFF9C9395);
  static const ink4Dark = Color(0xFF776F71);
  static const bubbleDark = Color(0xFF2D2D2D);
  static const borderDark = Color(0x1FFFFFFF);

  static const bgLight = Color(0xFFFFFFFF);
  static const sidebarLight = Color(0xFFFAFAFA);
  static const inputLight = Color(0xFFFFFFFF);
  static const inkLight = Color(0xFF161616);
  static const ink2Light = Color(0xFF70696B);
  static const ink3Light = Color(0xFF91888B);
  static const bubbleLight = Color(0xFFF4F2F3);
  static const borderLight = Color(0xFFE9E9E9);

  static ColorScheme scheme(bool isDark) {
    return isDark
        ? const ColorScheme(
            brightness: Brightness.dark,
            primary: accent,
            onPrimary: Color(0xFFFDFDFD),
            primaryContainer: Color(0xFF48261B),
            onPrimaryContainer: Color(0xFFF6D5C4),
            secondary: surface2Dark,
            onSecondary: inkDark,
            secondaryContainer: surface2Dark,
            onSecondaryContainer: inkDark,
            tertiary: accent,
            onTertiary: Colors.white,
            error: Color(0xFFF87171),
            onError: Colors.black,
            surface: bgDark,
            onSurface: inkDark,
            surfaceDim: Color(0xFF141414),
            surfaceBright: surface3Dark,
            surfaceContainerLowest: inputDark,
            surfaceContainerLow: surface1Dark,
            surfaceContainer: surface1Dark,
            surfaceContainerHigh: surface2Dark,
            surfaceContainerHighest: surface3Dark,
            onSurfaceVariant: ink2Dark,
            outline: Color(0xFF4A4A4A),
            outlineVariant: Color(0xFF2A2A2A),
            surfaceTint: Colors.transparent,
            shadow: Colors.black,
            scrim: Color(0x7F000000),
          )
        : const ColorScheme(
            brightness: Brightness.light,
            primary: accent,
            onPrimary: Colors.white,
            primaryContainer: Color(0xFFF6DED7),
            onPrimaryContainer: Color(0xFF5E2C18),
            secondary: Color(0xFFF4F4F4),
            onSecondary: inkLight,
            secondaryContainer: Color(0xFFF4F2F3),
            onSecondaryContainer: inkLight,
            tertiary: accent,
            onTertiary: Colors.white,
            error: Color(0xFFD92D20),
            onError: Colors.white,
            surface: bgLight,
            onSurface: inkLight,
            surfaceDim: Color(0xFFF2F2F2),
            surfaceBright: Colors.white,
            surfaceContainerLowest: Colors.white,
            surfaceContainerLow: Color(0xFFFAFAFA),
            surfaceContainer: Color(0xFFF4F4F4),
            surfaceContainerHigh: Color(0xFFF4F4F4),
            surfaceContainerHighest: Color(0xFFF0F0F0),
            onSurfaceVariant: ink2Light,
            outline: Color(0xFFCFCFCF),
            outlineVariant: borderLight,
            surfaceTint: Colors.transparent,
            shadow: Colors.black12,
            scrim: Color(0x66000000),
          );
  }

  static DshColors colors(bool isDark) {
    final base = DshColors.forAccent(isDark ? Brightness.dark : Brightness.light, AppAccent.derive(accent, id: 'claude'));
    return base.copyWith(
      codeWellBg: isDark ? surface1Dark : const Color(0xFFF7F7F7),
      codeWellHeader: isDark ? surface2Dark : const Color(0xFFF0F0F0),
      codeWellFg: isDark ? inkDark : inkLight,
      codeWellBorder: isDark ? const Color(0xFF2A2A2A) : borderLight,
      textTertiary: isDark ? ink3Dark : ink3Light,
      success: isDark ? const Color(0xFF8CBF96) : const Color(0xFF3D7550),
      warning: isDark ? const Color(0xFFE2A45F) : const Color(0xFFA4621D),
      danger: isDark ? const Color(0xFFF87171) : const Color(0xFFD92D20),
      info: isDark ? linkDark : const Color(0xFF2A78D6),
    );
  }

  static GlassStyle _glass(Color fill, Color hairline) {
    return GlassStyle(
      fill: fill,
      fallbackFill: fill,
      hairline: hairline,
      rim: Colors.transparent,
      blurSigma: 0,
      hairlineWidth: 0.5,
      shadows: const [],
    );
  }

  static DshSurfaces surfaces(bool isDark, bool blurEnabled) {
    final accentObj = AppAccent.derive(accent, id: 'claude');
    final base = isDark ? DshSurfaces.dark(accentObj, blurEnabled: false) : DshSurfaces.light(accentObj, blurEnabled: false);
    final bg = isDark ? bgDark : bgLight;
    final border = isDark ? borderDark : borderLight;
    return base.copyWith(
      backdropTop: bg,
      backdropBottom: bg,
      glowPrimary: Colors.transparent,
      glowSecondary: Colors.transparent,
      userBubble: isDark ? bubbleDark : bubbleLight,
      onUserBubble: isDark ? inkDark : inkLight,
      chrome: _glass(isDark ? sidebarDark : sidebarLight, border),
      sheet: _glass(isDark ? surface1Dark : bgLight, border),
      card: _glass(isDark ? cardDark : bgLight, border),
      pill: _glass(isDark ? surface1Dark : bubbleLight, border),
      blurEnabled: false,
    );
  }
}
