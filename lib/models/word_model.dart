import 'package:hive/hive.dart';
part 'word_model.g.dart';

@HiveType(typeId: 0)
class Word extends HiveObject {
  @HiveField(0)
  final String word;

  @HiveField(1)
  final String definition;

  @HiveField(2)
  final String partOfSpeech;

  @HiveField(3)
  final String example;

  Word({
    required this.word,
    required this.definition,
    this.partOfSpeech = '',
    this.example = '',
  });
}
