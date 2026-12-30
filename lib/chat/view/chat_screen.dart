import 'dart:math' as math;

import 'package:claude_incognito_mode/animation/animation.dart';
import 'package:claude_incognito_mode/chat/widgets/widgets.dart';
import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class ChatScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.brightnessOf(context);
    final colors = AppColors.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: switch (brightness) {
        Brightness.light => SystemUiOverlayStyle.dark,
        Brightness.dark => SystemUiOverlayStyle.light,
      },
      child: Scaffold(
        backgroundColor: colors.background,
        body: IncognitoScope(
          // One layer for all the glass, so the backdrop is captured once per
          // frame.
          child: LiquidGlassLayer(
            settings: LiquidGlassSettings.ios27Regular(brightness: brightness),
            defaultAppearance: LiquidGlassAppearance.ios27Regular(
              brightness: brightness,
            ),
            child: SafeArea(
              bottom: false,
              minimum: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MenuButton(),
                      IncognitoButton(),
                    ],
                  ),
                  const Expanded(
                    child: _Content(),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: const Composer(),
                  ),
                  const SizedBox(height: 12),
                  const BottomBar(),
                  SizedBox(
                    height: math.max(
                      MediaQuery.paddingOf(context).bottom - 4,
                      16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SequentialCrossFade(
        showSecond: IncognitoScope.isIncognitoOf(context),
        first: const Greeting(),
        second: const IncognitoNotice(),
      ),
    );
  }
}
