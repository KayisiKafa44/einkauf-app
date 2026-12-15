import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/home_screen.dart';

class EinkaufApp extends StatelessWidget {
  const EinkaufApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Einkauf',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF173B3D),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4C9E91),
          brightness: Brightness.dark,
          surface: const Color(0xFF21494A),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF173B3D),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('de'), Locale('en'), Locale('tr')],
      home: const HomeScreen(),
    );
  }
}
