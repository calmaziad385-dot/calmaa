
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class Three extends StatelessWidget {
  const Three({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: Color(0xffFFC800),
        ),
        title: Image.asset(
          "assets/calma/img_34.png",
          height: 48,
          fit: BoxFit.contain,
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            FadeInDown(
              duration: const Duration(milliseconds: 800),
              child: const Text(
                "Menu",
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffFFC800),
                  letterSpacing: 2,
                ),
              ),
            ),

            const SizedBox(height: 20),

            FadeInUp(
              delay: const Duration(milliseconds: 300),
              duration: const Duration(milliseconds: 1000),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: InteractiveViewer(
                    minScale: 1,
                    maxScale: 4,
                    child: Image.asset(
                      "assets/calma/img_39.png",
                      width: screenWidth - 24,
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            FadeInUp(
              delay: const Duration(milliseconds: 500),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.phone,
                    color: Color(0xffFFC800),
                    size: 22,
                  ),
                  SizedBox(width: 10),
                  Text(
                    "01130607122",
                    style: TextStyle(
                      color: Color(0xffFFC800),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
