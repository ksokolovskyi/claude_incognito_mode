import 'package:claude_incognito_mode/chat/chat.dart';
import 'package:claude_incognito_mode/theme/theme.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Claude Incognito Mode',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(surface: AppColors.light.background),
        scaffoldBackgroundColor: AppColors.light.background,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.dark(surface: AppColors.dark.background),
        scaffoldBackgroundColor: AppColors.dark.background,
      ),
      home: const ChatScreen(),
    );
  }
}
