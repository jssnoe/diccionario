import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/word_model.dart';

class VocabProvider extends ChangeNotifier {
  final Box _box = Hive.box('vocabBox');
  List<Word> _words = [];

  VocabProvider() {
    _load();
  }

  List<Word> get words => _words;

  void _load() {
    _words = _box.values.cast<Word>().toList();
    notifyListeners();
  }

  Future<void> addWord(Word word) async {
    // Evita duplicados
    if (_words.any((w) => w.word.toLowerCase() == word.word.toLowerCase()))
      return;
    await _box.add(word);
    _load();
  }

  Future<void> removeWord(int index) async {
    await _box.deleteAt(index);
    _load();
  }

  Future<void> clearAll() async {
    await _box.clear();
    _load();
  }
}
