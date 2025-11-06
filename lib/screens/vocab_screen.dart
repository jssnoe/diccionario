import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/vocab_provider.dart';

class VocabScreen extends StatelessWidget {
  const VocabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vocab = Provider.of<VocabProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi vocabulario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () async {
              await vocab.clearAll();
            },
          ),
        ],
      ),
      body: vocab.words.isEmpty
          ? const Center(child: Text('Aún no has guardado palabras'))
          : ListView.builder(
              itemCount: vocab.words.length,
              itemBuilder: (context, index) {
                final w = vocab.words[index];
                return ListTile(
                  title: Text(w.word),
                  subtitle: Text(w.definition),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => vocab.removeWord(index),
                  ),
                );
              },
            ),
    );
  }
}
