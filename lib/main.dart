import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'providers/vocab_provider.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  // Si usas TypeAdapters, registra aquí
  // Hive.registerAdapter(WordAdapter());

  await Hive.openBox('vocabBox');
  runApp(const MyApp());
}
