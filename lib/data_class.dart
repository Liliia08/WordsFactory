class WordData {
  final String word;
  final String transcription;
  final String partOfSpeech;
  final List<String> meanings;
  final List<String> examples;

  WordData({
    required this.word,
    required this.transcription,
    required this.partOfSpeech,
    required this.meanings,
    required this.examples,
  });

  factory WordData.fromJson(Map<String, dynamic> json) {
    final meaningsList = json['meanings'] as List? ?? [];
    final firstMeaning = meaningsList.isNotEmpty ? meaningsList[0] : {};

    // Получаем транскрипцию из phonetics
    String transcription = '';
    final phonetics = json['phonetics'] as List? ?? [];
    for (var phonetic in phonetics) {
      if (phonetic['text'] != null && phonetic['text'].toString().isNotEmpty) {
        transcription = phonetic['text'];
        break;
      }
    }

    // Получаем ВСЕ определения и ВСЕ примеры
    List<String> meanings = [];
    List<String> examples = [];

    for (var meaning in meaningsList) {
      final defs = meaning['definitions'] as List? ?? [];
      for (var def in defs) {
        // Добавляем все определения
        if (def['definition'] != null && def['definition'].toString().isNotEmpty) {
          meanings.add(def['definition'].toString());
        }
        // Добавляем все примеры (не только из первого определения)
        if (def['example'] != null && def['example'].toString().isNotEmpty) {
          examples.add(def['example'].toString());
        }
      }
    }

    return WordData(
      word: json['word']?.toString() ?? '',
      transcription: transcription,
      partOfSpeech: firstMeaning['partOfSpeech']?.toString() ?? '',
      meanings: meanings,
      examples: examples,
    );
  }
}
