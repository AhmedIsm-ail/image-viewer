import 'package:flutter/material.dart';

class ImageViewScreen extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const ImageViewScreen({
    super.key,
    required this.images,
    required this.initialIndex,
  });

  @override
  State<ImageViewScreen> createState() => _ImageViewScreenState();
}

class _ImageViewScreenState extends State<ImageViewScreen> {
  late PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image Viewer')),
      body: PageView.builder(
        controller: _controller,
        itemCount: widget.images.length,
        itemBuilder: (context, index) {
          return Center(
            child: Image.asset(
              widget.images[index],
              fit: BoxFit.contain,
              width: double.infinity,
            ),
          );
        },
      ),
    );
  }
}
