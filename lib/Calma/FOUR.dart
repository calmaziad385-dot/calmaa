import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class Four extends StatelessWidget {
  const Four({super.key});

  void _openImageViewer(BuildContext context, String imagePath, String title) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _SingleMenuViewer(
          imagePath: imagePath,
          title: title,
        ),
      ),
    );
  }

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
          fit: BoxFit.contain,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          children: [
            FadeInDown(
              duration: const Duration(milliseconds: 800),
              child: const Column(
                children: [
                  Text(
                    'Menu',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff22455B),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Tap any menu to zoom',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xff22455B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            FadeInUp(
              delay: const Duration(milliseconds: 250),
              duration: const Duration(milliseconds: 800),
              child: _MenuFrameCard(
                imagePath: 'assets/calma/img_40.png',
                label: 'Menu 1',
                onTap: () => _openImageViewer(
                  context,
                  'assets/calma/img_40.png',
                  'Menu 1',
                ),
              ),
            ),
            const SizedBox(height: 18),
            FadeInUp(
              delay: const Duration(milliseconds: 450),
              duration: const Duration(milliseconds: 800),
              child: _MenuFrameCard(
                imagePath: 'assets/calma/img_41.png',
                label: 'Menu 2',
                onTap: () => _openImageViewer(
                  context,
                  'assets/calma/img_41.png',
                  'Menu 2',
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _MenuFrameCard extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback onTap;

  const _MenuFrameCard({
    required this.imagePath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.55),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: const Color(0xff22455B).withValues(alpha: 0.25),
              width: 1.5,
            ),
          ),
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ImageFiltered(
                      imageFilter: ImageFilter.blur(
                        sigmaX: 2.2,
                        sigmaY: 2.2,
                      ),
                      child: Image.asset(
                        imagePath,
                        width: double.infinity,
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffF4E7D6).withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: const Color(0xff5C3A21).withValues(alpha: 0.5),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(width: 6),
                          Text(
                            'Press',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff5C3A21),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff22455B),
                    ),
                  ),
                  const Text(
                    'Press to open',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff22455B),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SingleMenuViewer extends StatefulWidget {
  final String imagePath;
  final String title;

  const _SingleMenuViewer({
    required this.imagePath,
    required this.title,
  });

  @override
  State<_SingleMenuViewer> createState() => _SingleMenuViewerState();
}

class _SingleMenuViewerState extends State<_SingleMenuViewer> {
  final TransformationController _controller = TransformationController();
  TapDownDetails? _doubleTapDetails;

  static const Color _menuBgColor = Color(0xffF4E7D6);
  static const Color _brownColor = Color(0xff5C3A21);

  void _handleDoubleTap() {
    if (_controller.value != Matrix4.identity()) {
      _controller.value = Matrix4.identity();
    } else if (_doubleTapDetails != null) {
      final pos = _doubleTapDetails!.localPosition;
      const scale = 2.0;
      _controller.value = Matrix4.identity()
        ..translate(-pos.dx * (scale - 1), -pos.dy * (scale - 1))
        ..scale(scale);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _menuBgColor,
      appBar: AppBar(
        backgroundColor: _menuBgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: _brownColor),
        title: Text(
          widget.title,
          style: const TextStyle(
            color: _brownColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: GestureDetector(
          onDoubleTapDown: (details) => _doubleTapDetails = details,
          onDoubleTap: _handleDoubleTap,
          child: InteractiveViewer(
            transformationController: _controller,
            minScale: 1.0,
            maxScale: 4.0,
            panEnabled: true,
            scaleEnabled: true,
            clipBehavior: Clip.hardEdge,
            child: Image.asset(
              widget.imagePath,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}