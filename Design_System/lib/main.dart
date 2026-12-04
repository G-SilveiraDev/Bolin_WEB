
import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/design_system_showcase.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BolinApp());
}

class BolinApp extends StatelessWidget {
  const BolinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bolin Design System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const DesignSystemShowcase(),
    );
  }
}
