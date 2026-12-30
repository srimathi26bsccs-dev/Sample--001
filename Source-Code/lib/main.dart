import 'package:flutter/material.dart';
import 'screens/home_shell.dart';
import 'services/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MemoryLaneApp(appState: AppState()));
}

class MemoryLaneApp extends StatelessWidget {
  final AppState appState;
  const MemoryLaneApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        return MaterialApp(
          title: 'Memory Lane Elders',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(highContrast: appState.highContrast),
          darkTheme: AppTheme.dark(highContrast: appState.highContrast),
          themeMode: appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          builder: (context, child) {
            final media = MediaQuery.of(context);
            return MediaQuery(
              data: media.copyWith(
                textScaler: TextScaler.linear(appState.fontScale),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: HomeShell(appState: appState),
        );
      },
    );
  }
}
