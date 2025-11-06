import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';

class FlipCardWidget extends StatelessWidget {
  final String frontText;
  final String backText;
  const FlipCardWidget({
    super.key,
    required this.frontText,
    required this.backText,
  });

  @override
  Widget build(BuildContext context) {
    return FlipCard(
      direction: FlipDirection.HORIZONTAL,
      front: Card(
        color: Colors.blue[100],
        elevation: 3,
        child: Center(
          child: Text(
            frontText,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      back: Card(
        color: Colors.blue[50],
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Text(backText, style: const TextStyle(fontSize: 20)),
          ),
        ),
      ),
    );
  }
}
