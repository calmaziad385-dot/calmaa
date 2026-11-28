
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class Four extends StatelessWidget {
  const Four({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4E7D6),

      appBar: AppBar(
        backgroundColor: const Color(0xffF4E7D6),
        elevation: 0,
        centerTitle: true,
        title: Image.asset(
          'assets/calma/img_25.png',
          height: 55,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(6),

          child: Column(
            children: [
              FadeInDown(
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

              FadeInDown(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 4,
                  panEnabled: true,
                  scaleEnabled: true,
                  boundaryMargin: const EdgeInsets.all(100),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/calma/img_40.png',
                        width: double.infinity,
                        fit: BoxFit.contain,
                      ),

                      Image.asset(
                        'assets/calma/img_41.png',
                        width: double.infinity,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
