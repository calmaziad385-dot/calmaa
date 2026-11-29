import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class Four extends StatefulWidget {
  const Four({super.key});

  @override
  State<Four> createState() => _FourState();
}

class _FourState extends State<Four> {
  final TransformationController _controller = TransformationController();
  final ScrollController _scrollController = ScrollController();
  TapDownDetails? _doubleTapDetails;
  bool _isZoomed = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScaleChanged);
  }

  void _onScaleChanged() {
    final zoomed = _controller.value.getMaxScaleOnAxis() > 1.02;
    if (zoomed != _isZoomed) {
      setState(() {
        _isZoomed = zoomed;
      });
    }
  }

  void _onDoubleTap() {
    if (_isZoomed || _controller.value != Matrix4.identity()) {
      _controller.value = Matrix4.identity();
    } else if (_doubleTapDetails != null) {
      final pos = _doubleTapDetails!.localPosition;
      const scale = 2.2;
      _controller.value = Matrix4.identity()
        ..translate(-pos.dx * (scale - 1), -pos.dy * (scale - 1))
        ..scale(scale);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onScaleChanged);
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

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
        controller: _scrollController,
        physics: _isZoomed
            ? const NeverScrollableScrollPhysics()
            : const ClampingScrollPhysics(),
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
                child: GestureDetector(
                  onDoubleTapDown: (details) => _doubleTapDetails = details,
                  onDoubleTap: _onDoubleTap,
                  child: InteractiveViewer(
                    transformationController: _controller,
                    panEnabled: true,
                    scaleEnabled: true,
                    minScale: 1.0,
                    maxScale: 5.0,
                    clipBehavior: Clip.none,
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
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}