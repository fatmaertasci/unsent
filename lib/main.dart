import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_fonts/google_fonts.dart'; // Ensure fonts are initialized or just used
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/add_message_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('messages');
  
  runApp(const UnsentApp());
}

class UnsentApp extends StatelessWidget {
  const UnsentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unsent',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/add': (context) => const AddMessageScreen(),
      },
    );
  }
}
