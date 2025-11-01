import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'saved_word.dart';

class StorageService {
  static const String _savedWordsKey = 'saved_words';

  // Альтернативное хранение в памяти (резервное решение)
  static List<SavedWord> _memoryStorage = [];

  static Future<void> saveWord(SavedWord word) async {
    try {
      print('=== Попытка сохранения слова: ${word.word} ===');
      final prefs = await SharedPreferences.getInstance();
      final savedWords = await getSavedWords();

      print('Текущее количество сохраненных слов: ${savedWords.length}');

      // Проверяем, нет ли уже такого слова
      if (!savedWords.any((w) => w.word == word.word)) {
        savedWords.add(word);
        final wordsJson = savedWords.map((w) => w.toJson()).toList();
        await prefs.setString(_savedWordsKey, json.encode(wordsJson));
        print('=== Слово "${word.word}" успешно сохранено в SharedPreferences ===');

        // Также сохраняем в памяти для резерва
        if (!_memoryStorage.any((w) => w.word == word.word)) {
          _memoryStorage.add(word);
        }
      } else {
        print('=== Слово "${word.word}" уже существует ===');
      }
    } on PlatformException catch (e) {
      print('=== ОШИБКА SharedPreferences: $e ===');
      // Сохраняем в памяти как резервный вариант
      await _saveToMemory(word);
    } catch (e) {
      print('=== ОБЩАЯ ОШИБКА: $e ===');
      // Сохраняем в памяти как резервный вариант
      await _saveToMemory(word);
    }
  }

  static Future<List<SavedWord>> getSavedWords() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final wordsJson = prefs.getString(_savedWordsKey);

      if (wordsJson != null && wordsJson.isNotEmpty) {
        final List<dynamic> wordsList = json.decode(wordsJson);
        final List<SavedWord> savedWords = wordsList.map((json) => SavedWord.fromJson(json)).toList();
        print('=== Загружено ${savedWords.length} слов из SharedPreferences ===');
        return savedWords;
      } else {
        print('=== В SharedPreferences нет сохраненных слов ===');
        return _memoryStorage;
      }
    } on PlatformException catch (e) {
      print('=== ОШИБКА чтения SharedPreferences: $e ===');
      return await _getFromMemory();
    } catch (e) {
      print('=== ОШИБКА декодирования JSON: $e ===');
      return await _getFromMemory();
    }
  }

  // Резервное хранение в памяти
  static Future<void> _saveToMemory(SavedWord word) async {
    if (!_memoryStorage.any((w) => w.word == word.word)) {
      _memoryStorage.add(word);
      print('=== Слово "${word.word}" сохранено в памяти ===');
      print('=== Всего слов в памяти: ${_memoryStorage.length} ===');
    } else {
      print('=== Слово "${word.word}" уже есть в памяти ===');
    }
  }

  static Future<List<SavedWord>> _getFromMemory() async {
    print('=== Загружено ${_memoryStorage.length} слов из памяти ===');
    return _memoryStorage;
  }

  // Функция для очистки хранилища (для тестирования)
  static Future<void> clearStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_savedWordsKey);
      _memoryStorage.clear();
      print('=== Хранилище очищено ===');
    } catch (e) {
      print('=== ОШИБКА очистки: $e ===');
    }
  }

  // Функция для проверки наличия слова
  static Future<bool> isWordSaved(String word) async {
    final savedWords = await getSavedWords();
    return savedWords.any((w) => w.word == word);
  }

  // Функция для удаления слова
  static Future<void> removeWord(String word) async {
    try {
      final savedWords = await getSavedWords();
      final filteredWords = savedWords.where((w) => w.word != word).toList();

      final prefs = await SharedPreferences.getInstance();
      final wordsJson = filteredWords.map((w) => w.toJson()).toList();
      await prefs.setString(_savedWordsKey, json.encode(wordsJson));

      _memoryStorage.removeWhere((w) => w.word == word);

      print('=== Слово "$word" удалено ===');
    } catch (e) {
      print('=== ОШИБКА удаления: $e ===');
    }
  }
}
