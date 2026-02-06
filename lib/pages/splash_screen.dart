import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          //background putih
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.white,
          ),

          //vektor 
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SizedBox(
              width: 300,
              child: Image.asset(
                'assets/vektor_loading.png',
                fit: BoxFit.contain,
              ),
            ),
          ),

          // surabaya hero
          Positioned(
            top: -50,
            left: 0,
            right: 0,
            child: SizedBox(
              width: 250,
              height: 350,
              child: Image.asset(
                'assets/surabaya_hero.png',
              ),
            ),
          ),

          //konten utama teks dan logo
          SafeArea(
            child: SizedBox(
              width: double.infinity, 
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center, 
                children: [
                  const SizedBox(height: 60),
                  const Text(
                    'Selamat Datang\ndi KantorKu',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4)],
                    ),
                  ),
                  
                  const Spacer(),

                  SizedBox(
                    height: 200,
                    width: 200,
                    child: Center(
                      child: Image.asset('assets/logo_kantorku.png',
                        width: 200,
                        height: 200,
                      ),
                    )
                  ),

                  const SizedBox(height: 20),

                  // Teks Pemerintah Kota Surabaya
                  const Text(
                    'PEMERINTAH KOTA SURABAYA',
                    textAlign: TextAlign.center, 
                    style: TextStyle(
                      color: Color(0xFF2731A1),
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const Spacer(),

                  const Padding(
                    padding: EdgeInsets.only(bottom: 40),
                    child: Text(
                      'v 2.3.1',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF2731A1),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}