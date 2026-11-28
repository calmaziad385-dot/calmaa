
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class Four extends StatefulWidget {
  const Four({super.key});

  @override
  State<Four> createState() => _FourState();
}

class _FourState extends State<Four> {
  int currentPage = 0;
  bool isZoomed = false;

  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4E7D6),

      appBar: isZoomed
          ? null
          : AppBar(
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
          if (!isZoomed) ...[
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
                const Icon(
                  Icons.swipe,
                  color: Color(0xff22455B),
                  size: 20,
                ),
                const SizedBox(width: 6),
                const Text(
                  "Swipe to explore",
                  style: TextStyle(
                    color: Color(0xff22455B),
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  currentPage == 0
                      ? Icons.arrow_forward
                      : Icons.arrow_back,
                  color: const Color(0xff22455B),
                  size: 22,
                ),
              ],
            ),

            const SizedBox(height: 8),
          ],

          Expanded(
            child: PageView(
              controller: _pageController,
              physics: isZoomed
                  ? const NeverScrollableScrollPhysics()
                  : const PageScrollPhysics(),

              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                  isZoomed = false;
                });
              },

              children: [
                MenuPage(
                  key: const ValueKey('calma_menu_1'),
                  image: "assets/calma/img_40.png",
                  onZoomChanged: (value) {
                    if (isZoomed != value) {
                      setState(() {
                        isZoomed = value;
                      });
                    }
                  },
                ),

                MenuPage(
                  key: const ValueKey('calma_menu_2'),
                  image: "assets/calma/img_41.png",
                  onZoomChanged: (value) {
                    if (isZoomed != value) {
                      setState(() {
                        isZoomed = value;
                      });
                    }
                  },
                ),
              ],
            ),
          ),

          if (!isZoomed) ...[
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
        ],
      ),
    );
  }
}

class MenuPage extends StatefulWidget {
  final String image;
  final Function(bool) onZoomChanged;

  const MenuPage({
    super.key,
    required this.image,
    required this.onZoomChanged,
  });

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  late TransformationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TransformationController();
  }

  void _handleInteraction() {
    final scale = _controller.value.getMaxScaleOnAxis();
    widget.onZoomChanged(scale > 1.05);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return InteractiveViewer(
          transformationController: _controller,
          minScale: 1,
          maxScale: 10,
          panEnabled: true,
          scaleEnabled: true,
          alignment: Alignment.center,
          clipBehavior: Clip.hardEdge,
          boundaryMargin: const EdgeInsets.all(20),

          onInteractionEnd: (_) => _handleInteraction(),

          child: SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            child: Image.asset(
              widget.image,
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  }
}
