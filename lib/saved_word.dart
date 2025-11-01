class SavedWord {
  final String word;
  final String transcription;
  final String partOfSpeech;
  final String meaning;
  final String example;

  SavedWord({
    required this.word,
    required this.transcription,
    required this.partOfSpeech,
    required this.meaning,
    required this.example,
  });

  Map<String, dynamic> toJson() {
    return {
      'word': word,
      'transcription': transcription,
      'partOfSpeech': partOfSpeech,
      'meaning': meaning,
      'example': example,
    };
  }

  factory SavedWord.fromJson(Map<String, dynamic> json) {
    return SavedWord(
      word: json['word'] ?? '',
      transcription: json['transcription'] ?? '',
      partOfSpeech: json['partOfSpeech'] ?? '',
      meaning: json['meaning'] ?? '',
      example: json['example'] ?? '',
    );
  }

  @override
  String toString() {
    return 'SavedWord{word: $word, transcription: $transcription, partOfSpeech: $partOfSpeech, meaning: $meaning, example: $example}';
  }
}
