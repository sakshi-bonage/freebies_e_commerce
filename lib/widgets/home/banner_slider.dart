import 'package:flutter/material.dart';
import '../app_image.dart';

class BannerSlider extends StatefulWidget {
  final List<String> banners;
  final double height;

  const BannerSlider({super.key, required this.banners, this.height = 160});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            itemCount: widget.banners.length,
            onPageChanged: (i) => setState(() => _current = i),
            itemBuilder: (context, index) => AppImage(
              path: widget.banners[index],
              width: double.infinity,
              borderRadius: BorderRadius.circular(w * 0.03),
            ),
          ),
        ),
        SizedBox(height: w * 0.02),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: w * 0.008),
              width: _current == i ? w * 0.04 : w * 0.015,
              height: w * 0.015,
              decoration: BoxDecoration(
                color: _current == i ? Colors.black : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(w * 0.01),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
