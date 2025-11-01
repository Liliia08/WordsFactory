import 'package:flutter/material.dart';
import 'video_page.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'data_class.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';
import 'saved_word.dart';

class WordPage extends StatefulWidget {
  const WordPage({super.key});

  @override
  State<WordPage> createState() => _WordPageState();
}

class _WordPageState extends State<WordPage> {
  int _selectedIndex = 0;
  bool _hasSearched = false;
  bool _isLoading = false;
  WordData? _word;
  String _errorMessage = ' ';

  // Функция для поиска слова в API
  void _searchWord(String query) async {
    // Если поле пустое - сбрасываем состояние
    if (query.isEmpty) {
      setState(() {
        _hasSearched = false;
        _word = null;
        _errorMessage = '';
        _isLoading = false;
      });
      return;
    }

    // Начинаем загрузку
    setState(() {
      _isLoading = true;
      _hasSearched = true;
      _errorMessage = '';
    });

    try {
      // Делаем запрос к API
      final response = await http.get(
        Uri.parse('https://api.dictionaryapi.dev/api/v2/entries/en/$query'),
      );

      // Обрабатываем ответ
      if (response.statusCode == 200) {
        // Успешный запрос
        final List<dynamic> data = json.decode(response.body);
        print('API Response: ${data[0]}');
        setState(() {
          _word = WordData.fromJson(data[0]);
          _isLoading = false;
        });
      } else {
        // Слово не найдено
        setState(() {
          _word = null;
          _isLoading = false;
          _errorMessage = 'Word not found';
        });
      }
    } catch (e) {
      setState(() {
        _word = null;
        _isLoading = false;
        _errorMessage = 'Error: $e';
      });
    }
  }

  // Функция добавления в словарь
  void _addToDictionary() async {
    if (_word != null) {
      print('=== НАЧАЛО СОХРАНЕНИЯ ===');

      final savedWord = SavedWord(
        word: _word!.word,
        transcription: _word!.transcription,
        partOfSpeech: _word!.partOfSpeech,
        meaning: _word!.meanings.isNotEmpty ? _word!.meanings[0] : '',
        example: _word!.examples.isNotEmpty ? _word!.examples[0] : '',
      );

      try {
        await StorageService.saveWord(savedWord);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('"${_word!.word}" added to dictionary'),
            duration: Duration(seconds: 2),
          ),
        );
      } catch (e) {
        print('=== ОШИБКА: $e ===');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving word'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: Color(0xFFE3562A),
          ),
          SizedBox(height: 16),
          Text(
            'Searching...',
            style: TextStyle(
              fontSize: 16,
              fontFamily: 'Rubik',
              color: Color(0xFF78746D),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Text(
        _errorMessage.isNotEmpty ? _errorMessage : 'Word not found',
        style: TextStyle(
          fontSize: 16,
          fontFamily: 'Rubik',
          color: Color(0xFF78746D),
        ),
      ),
    );
  }

  Widget _buildWordResult() {
    return SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

          // Слово и транскрипция на одной строке
          Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(

              '${_word!.word[0].toUpperCase()}${_word!.word.substring(1)}',
              style: TextStyle(
                fontSize: 24,
                fontFamily: 'Rubik',
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 8),
            if (_word!.transcription.isNotEmpty)
              Text(
                '[${_word!.transcription}]',
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'Rubik',
                  color: Color(0xFFE3562A),
                  fontWeight: FontWeight.w400,
                ),
              ),
            SizedBox(width:10,height: 25,),
            Image.asset('assets/icon/sound.png',height: 22.13, width:25.33, fit:BoxFit.contain,)
          ],
        ),
        SizedBox(height: 18),

        // Part of Speech на одной строке
        Row(
          children: [
            Text(
              'Part of Speech:',
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'Rubik',
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 8),
            Text(
              _word!.partOfSpeech,
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'Rubik',
                color: Colors.black,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),

        SizedBox(height: 16),

        // Meanings заголовок СВЕРХУ рамки
        Text(
          'Meanings:',
          style: TextStyle(
            fontSize: 16,
            fontFamily: 'Rubik',
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),

        SizedBox(height: 11),

        // ОДНА рамка с Meaning и Example
        if (_word!.meanings.isNotEmpty || _word!.examples.isNotEmpty)
    Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFBEBAB3)),
      ),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          // Meaning
          if (_word!.meanings.isNotEmpty)
      Text(
      _word!.meanings[0],
      style: TextStyle(
        fontSize: 14,
        fontFamily: 'Rubik',
        color: Colors.black,
        height: 1.4,
      ),
    ),

    // Example на одной строке
    if (_word!.examples.isNotEmpty) ...[
    SizedBox(height: 12),
    Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text(
    'Example:',
    style: TextStyle(
    fontSize: 14,
    fontFamily: 'Rubik',
    fontWeight: FontWeight.w400,
    color: Colors.lightBlueAccent,
    ),
    ),
    SizedBox(width: 8),
    Expanded(
    child: Text(
    '${_word!.examples[0]}',
    style: TextStyle(
    fontSize: 14,
    fontFamily: 'Rubik',
    color: Colors.black,
    height: 1.4,fontStyle: FontStyle.italic,
    ),
    ),
    ),],),],],),),

// Кнопка "Add to Dictionary"
            SizedBox(height: 294),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity, // ← занимает всю доступную ширину
                height: 56,
                child: ElevatedButton(
                  onPressed: _addToDictionary,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFE3562A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Add to Dictionary',
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Rubik',
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
    );
  }




  Widget _buildInitialState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/no_word_img.png',
            width: 375,
            height: 253,
          ),
          const SizedBox(height: 20),
          Text(
            'No word',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontFamily: 'Rubik',
              color: Color(0xFF3C3A36),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Input something to find it in dictionary',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontFamily: 'Rubik',
              color: Color(0xFF78746D),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  // Функция для переключения между разделами
  void _onItemTapped(int index) {
    if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const VideoPage()),
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Column(
          children: [
          const SizedBox(height: 16),// Поисковая строка
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 56,
                width: 343,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Color(0xFFBEBAB3)),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Image.asset(
                        'assets/icon/img.png',
                        width: 20,
                        height: 20,
                        fit: BoxFit.contain,
                      ),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.only(left: 16, right: 40, top: 16, bottom: 16),
                  ),
                  textAlign: TextAlign.left,
                  textAlignVertical: TextAlignVertical.center,
                  onChanged: _searchWord,
                ),
              ),
            ),
            // Контент в центре страницы
            Expanded(
              child: _isLoading
                  ? _buildLoadingState()
                  : _hasSearched
                  ? (_word != null ? _buildWordResult() : _buildNoResults())
                  : _buildInitialState(),
            ),
          ],
      ),
      // Нижняя навигационная панель
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),],
        ),
        child: BottomNavigationBar(
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icon/img_2.png',
                width: 24,
                height: 24,
                color: _selectedIndex == 0 ? const Color(0xFFE3562A) : Colors.grey,
              ),
              label: 'Dictionary',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icon/img_3.png',
                width: 24,
                height: 24,
                color: _selectedIndex == 1 ? const Color(0xFFE3562A) : Colors.grey,
              ),
              label: 'Training',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icon/img_4.png',
                width: 20.4,
                height: 16.8,
                color: _selectedIndex == 2 ? const Color(0xFFE3562A) : Colors.grey,
              ),
              label: 'Video',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: const Color(0xFFE3562A),
          unselectedItemColor: Colors.grey,
          onTap: _onItemTapped,
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(
            fontFamily: 'Rubik',
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: 'Rubik',
          ),
        ),
      ),
    );
  }
}
