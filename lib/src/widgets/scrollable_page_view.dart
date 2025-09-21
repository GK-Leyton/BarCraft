import 'package:flutter/material.dart';

class ScrollablePageView extends StatefulWidget {
  final List<Widget> children;
  final double height;

  const ScrollablePageView({
    super.key,
    required this.children,
    required this.height,
  });

  @override
  State<ScrollablePageView> createState() => _ScrollablePageViewState();
}

class _ScrollablePageViewState extends State<ScrollablePageView> {
  late PageController _controller;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 1);
    _controller.addListener(() {
      final page = _controller.page?.round() ?? 0;
      if (page != _currentPage) {
        setState(() {
          _currentPage = page;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: Stack(
        children: [
          PageView(
            controller: _controller,
            padEnds: false,
            children: widget.children,
          ),

          // Flecha izquierda
          if (_currentPage > 0)
            Positioned(
              left: 8,
              top: 0,
              bottom: 0,
              child: IgnorePointer(
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 20,
                  color: Colors.black.withOpacity(0.4),
                ),
              ),
            ),

          // Flecha derecha
          if (_currentPage < widget.children.length - 1)
            Positioned(
              right: 8,
              top: 0,
              bottom: 0,
              child: IgnorePointer(
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 20,
                  color: Colors.black.withOpacity(0.4),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
