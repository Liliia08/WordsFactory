import 'package:app/first_page.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Задержка для перехода на следующий экран
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const FirstPage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/img.png',width:375,height: 264,),
              const SizedBox(height: 20),
              Text(
                'WordFactory',
                textAlign: TextAlign.center,
                style:
                const TextStyle(
                  fontSize: 40,
                  fontFamily: 'Rubik',
                  color: Colors.black87,
                    fontWeight: FontWeight.w700
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

