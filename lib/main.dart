import 'package:material_ui/material_ui.dart';

import 'features/auth/login_screen.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const SharelyApp());
}

class SharelyApp extends StatelessWidget {
  const SharelyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sharely',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const LoginScreen(),
    );
  }
}
