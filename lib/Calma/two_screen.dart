import 'package:animate_do/animate_do.dart';
import 'package:calma/Calma/FOUR.dart';
import 'package:calma/Calma/three.dart';
import 'package:flutter/material.dart';

class TwoScreen extends StatefulWidget {
  const TwoScreen({super.key});

  @override
  State<TwoScreen> createState() => _TwoScreenState();
}

class _TwoScreenState extends State<TwoScreen> {
  bool _isPrecached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isPrecached) {
      _isPrecached = true;
      precacheImage(const AssetImage("assets/calma/img_36.png"), context);
      precacheImage(const AssetImage("assets/calma/img_25.png"), context);
      precacheImage(const AssetImage("assets/calma/img_34.png"), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final cardWidth = screenWidth * 0.40;
    final imageSize = cardWidth * 0.70;

    return Scaffold(
      backgroundColor: const Color(0xffF4E7D6),
      body: Stack(
        children: [
          // BACKGROUND IMAGE
          Positioned.fill(
            child: Image.asset(
              "assets/calma/img_36.png",
              fit: BoxFit.cover,
              gaplessPlayback: true,
            ),
          ),

          // SCREEN CONTENT
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // WELCOME
                    FadeInDown(
                      child: const Text(
                        "Welcome to our place",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 29,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          letterSpacing: 1,
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // CHOOSE MENU
                    FadeInDown(
                      delay: const Duration(milliseconds: 200),
                      child: const Text(
                        "Choose Your Menu",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                          color: Color(0xff795C4B),
                        ),
                      ),
                    ),

                    const SizedBox(height: 55),

                    // CARDS
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // CALMA
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return Four();
                                },
                              ),
                            );
                          },
                          child: ZoomIn(
                            child: Container(
                              width: cardWidth,
                              height: cardWidth,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xffF4E7D6),
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: const Color(0xffE5D5C1),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/calma/img_25.png",
                                    width: imageSize,
                                    height: imageSize,
                                    fit: BoxFit.contain,
                                    gaplessPlayback: true,
                                  ),

                                  const SizedBox(height: 8),

                                  const Text(
                                    "Good Mood",
                                    style: TextStyle(
                                      color: Color(0xff22455B),
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: screenWidth * 0.04),

                        // DAGAG
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Three(),
                              ),
                            );
                          },
                          child: ZoomIn(
                            delay: const Duration(milliseconds: 200),
                            child: Container(
                              width: cardWidth,
                              height: cardWidth,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/calma/img_34.png",
                                    width: imageSize,
                                    height: imageSize,
                                    fit: BoxFit.contain,
                                    gaplessPlayback: true,
                                  ),

                                  const SizedBox(height: 8),

                                  const Text(
                                    "Good Food",
                                    style: TextStyle(
                                      color: Color(0xffFFC800),
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 50),

                    // FOOTER
                    FadeInUp(
                      child: const Text(
                        "ENJOY EVERY MOMENT",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 2.5,
                          color: Color(0xff737B65),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    FadeInUp(
                      child: const Icon(
                        Icons.favorite_border,
                        color: Color(0xff737B65),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}