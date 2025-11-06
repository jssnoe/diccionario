import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/word_model.dart';
import '../providers/vocab_provider.dart';
import '../services/dictionary_api_service.dart';
import 'vocab_screen.dart';
import 'flashcard_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _apiService = DictionaryApiService();
  Map<String, dynamic>? _result;
  bool _loading = false;

  Future<void> _searchWord() async {
    final word = _controller.text.trim();
    if (word.isEmpty) return;

    setState(() => _loading = true);
    final data = await _apiService.fetchWord(word);
    setState(() {
      _result = data;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final vocab = Provider.of<VocabProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Diccionario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.book),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const VocabScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.style),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FlashcardScreen()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Buscar palabra',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _searchWord,
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (_loading)
              const CircularProgressIndicator()
            else if (_result != null)
              Expanded(
                child: ListView.builder(
                  itemCount: _result!["meanings"].length,
                  itemBuilder: (context, index) {
                    final meaning = _result!["meanings"][index];
                    final definition =
                        meaning["definitions"][0]["definition"] ?? '';
                    final example = meaning["definitions"][0]["example"] ?? '';

                    final wordObj = Word(
                      word: _result!["word"],
                      definition: definition,
                      partOfSpeech: meaning["partOfSpeech"] ?? '',
                      example: example,
                    );

                    return Card(
                      child: ListTile(
                        title: Text(wordObj.word),
                        subtitle: Text(definition),
                        trailing: IconButton(
                          icon: const Icon(Icons.save),
                          onPressed: () {
                            vocab.addWord(wordObj);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Palabra guardada')),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
