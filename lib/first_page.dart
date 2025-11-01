import 'package:flutter/material.dart';
import 'login_page.dart'; // Добавьте этот импорт

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Функция для пропуска онбординга
  void _skipOnboarding() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const LoginPage(), // Изменено на LoginPage
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
      Column(
      children: [
      // PageView для свайпаемых страниц
      Expanded(
      child: PageView(
        controller: _pageController,
        onPageChanged: (int page) {
          setState(() {
            _currentPage = page;
          });
        },
        children: [
          // Страница 1
          _buildPage(
            imagePath: 'assets/images/img_1.png',
            title: 'Learn anytime \n and anywhere',
            description:
            'Quarantine is the perfect time to spend your \n day learning something new, from anywhere',
            color: Colors.white,
          ),
          // Страница 2
          _buildPage(
            imagePath: 'assets/images/img_2.png',
            title: 'Find a course \n for you',
            description:
            'Quarantine is the perfect time to spend your \n day learning something new, from anywhere!ion',
            color: Colors.white,
          ),
          // Страница 3
          _buildPage(
            imagePath: 'assets/images/img_3.png',
            title: 'Improve your skills',
            description:
            'Quarantine is the perfect time to spend your \n day learning something new, from anywhere!',
            color: Colors.white,
          ),
        ],
      ),
    ),

    // Индикаторы страниц
    _buildPageIndicators(),
    const SizedBox(height: 72),
    // Кнопка
    Padding(
    padding: const EdgeInsets.only(bottom: 50),
    child: SizedBox(
    width: 311,
    height: 56,
    child: ElevatedButton(
    onPressed: () {
    if (_currentPage < 2) {
    // Переход на следующую страницу
    _pageController.nextPage(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeIn,
    );
    } else {
    // Переход на главную страницу
    Navigator.of(context).pushReplacement(
    MaterialPageRoute(
    builder: (context) => const LoginPage(), // Изменено на LoginPage
    ),
    );
    }
    },
    style: ElevatedButton.styleFrom(
    backgroundColor: Color(0xFFE3562A),
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
    ),
    ),
    child: Text(
    _currentPage < 2 ? 'Next' : 'Let\'s start',
    style: const TextStyle(
    fontSize: 16,fontFamily: 'Rubik',
      fontWeight: FontWeight.w500,
    ),
    ),
    ),
    ),
    ),
      ],
      ),

          const SizedBox(height: 60),
          // Кнопка Skip в правом верхнем углу
          Positioned(
            top: MediaQuery.of(context).padding.top + 20,
            right: 16,
            child: _currentPage < 2
                ? TextButton(
              onPressed: _skipOnboarding,
              child: const Text(
                'Skip',
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'Rubik',
                  color: Color(0xFF78746D),
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
                : const SizedBox.shrink(), // Скрываем на последней странице
          ),
        ],
      ),
    );
  }

  Widget _buildPage({
    required String imagePath,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      color: color,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, width: 375, height: 264),
          const SizedBox(height: 30),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontFamily: 'Rubik',
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: 'Rubik',
                color: Colors.black54,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentPage == index ? Color(0xFF65AAEA) : Color(0xFFD5D4D4),
          ),
        );
      }),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}




