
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

      body: Column(
        children: [
          const SizedBox(height: 15),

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

          const SizedBox(height: 15),

          // MENU IMAGE
          Expanded(
            child: SingleChildScrollView(
              child: FadeInUp(
                duration: const Duration(milliseconds: 1000),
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
          ),

          // FIXED PHONE NUMBER
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: const BoxDecoration(
                color: Color(0xff171717),
                border: Border(
                  top: BorderSide(
                    color: Color(0xffFFC800),
                    width: 0.5,
                  ),
                ),
              ),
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
          ),
        ],
      ),
    );
  }
}
