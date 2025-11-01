import 'package:flutter/material.dart';
import 'word_page.dart';
import 'package:webview_flutter/webview_flutter.dart';

class VideoPage extends StatefulWidget {
  const VideoPage({super.key});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  int _selectedIndex = 2; // Индекс для Video (третий элемент)
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()  // ← ЭТАП 5: ДОБАВЛЯЕМ ЗДЕСЬ
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://ru.duolingo.com/'));
  }

  void _onItemTapped(int index) {
    if (index == 0) {
      // Переход на Dictionary (WordPage)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const WordPage()),
      );
    } else if (index == 1) {
      // Переход на Training (можно создать позже)
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => const TrainingPage()),
      // );
    }
    // Для index == 2 остаемся на VideoPage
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
      body: WebViewWidget (controller: _controller),
      // Нижняя навигационная панель
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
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
