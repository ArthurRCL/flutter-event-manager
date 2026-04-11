import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/login_view.dart';
import 'controllers/form_provider.dart';
import 'controllers/auth_controller.dart';
import 'controllers/event_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // A inicialização do SQLite FFI é feita de forma lazy dentro de db_native.dart
  // na primeira chamada a getDatabase(). O main.dart não importa sqflite
  // diretamente para garantir compatibilidade com a compilação web.
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FormProvider()),
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => EventController()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ALT-Events',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFFE0E0E0),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE0E0E0),
          secondary: Color(0xFF9E9E9E),
          surface: Color(0xFF1E1E1E),
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
      ),
      home: const LoginView(),
      debugShowCheckedModeBanner: false,
    );
  }
}
