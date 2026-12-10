import 'package:material_ui/material_ui.dart';

import 'constants.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'pesbook',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        primaryColor: fbPrimary,
        scaffoldBackgroundColor: const Color(0xFFE9EBEE),
      ),
      home: const HomeScreen(),
    );
  }
}
