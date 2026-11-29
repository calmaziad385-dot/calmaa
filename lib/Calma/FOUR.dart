import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class Four extends StatelessWidget {
  const Four({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF4E7D6),

      appBar: AppBar(
        backgroundColor: const Color(0xffF4E7D6),
        elevation: 0,
        centerTitle: true,
        title: Image.asset(
          'assets/calma/img_25.png',
          height: 55,
          fit: BoxFit.contain,
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            FadeInDown(
              duration: const Duration(milliseconds: 800),
              child: const Text(
                'Menu',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff22455B),
                ),
              ),
            ),

            const SizedBox(height: 10),

            FadeInUp(
              delay: const Duration(milliseconds: 300),
              duration: const Duration(milliseconds: 1000),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 4,
                  panEnabled: true,
                  scaleEnabled: true,

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/calma/img_40.png',
                        width: screenWidth - 12,
                        fit: BoxFit.fitWidth,
                      ),

                      Image.asset(
                        'assets/calma/img_41.png',
                        width: screenWidth - 12,
                        fit: BoxFit.fitWidth,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}