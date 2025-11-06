import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/vocab_provider.dart';
import '../widgets/flip_card_widget.dart';

class FlashcardScreen extends StatelessWidget {
  const FlashcardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vocab = Provider.of<VocabProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: vocab.words.isEmpty
          ? const Center(child: Text('No hay palabras para repasar'))
          : PageView.builder(
              itemCount: vocab.words.length,
              itemBuilder: (context, index) {
                final w = vocab.words[index];
                return Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: FlipCardWidget(
                    frontText: w.word,
                    backText: '${w.definition}\n\nEjemplo: ${w.example}',
                  ),
                );
              },
            ),
    );
  }
}
