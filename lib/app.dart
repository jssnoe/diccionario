import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/vocab_provider.dart';
import 'screens/search_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => VocabProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Diccionario App',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
        home: const SearchScreen(),
      ),
    );
  }
}
