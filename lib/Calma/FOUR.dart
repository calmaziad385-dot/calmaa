import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class Four extends StatefulWidget {
  const Four({super.key});

  @override
  State<Four> createState() => _FourState();
}

class _FourState extends State<Four> {
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4E7D6),

      appBar: AppBar(
        backgroundColor: const Color(0xffF4E7D6),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: Color(0xff22455B),
        ),
        title: Image.asset(
          "assets/calma/img_25.png",
          height: 48,
          fit: BoxFit.contain,
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),

          FadeInDown(
            duration: const Duration(milliseconds: 800),
            child: const Text(
              "Menu",
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xff22455B),
                letterSpacing: 2,
              ),
            ),
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(width: 6),
              const SizedBox(width: 8),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Expanded(
            child: PageView(
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },

              physics: const PageScrollPhysics(),

              children: [
                MenuPage(image: "assets/calma/img_40.png"),
                MenuPage(image: "assets/calma/img_41.png"),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                currentPage == 0
                    ? Icons.circle
                    : Icons.circle_outlined,
                color: const Color(0xff22455B),
                size: 12,
              ),
              const SizedBox(width: 10),
              Icon(
                currentPage == 1
                    ? Icons.circle
                    : Icons.circle_outlined,
                color: const Color(0xff22455B),
                size: 12,
              ),
            ],
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }
}

class MenuPage extends StatelessWidget {
  final String image;

  const MenuPage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return InteractiveViewer(
          minScale: 1,
          maxScale: 4,
          panEnabled: true,
          scaleEnabled: true,
          boundaryMargin: const EdgeInsets.all(50),

          child: SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,

            child: Image.asset(
              image,
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  }
}