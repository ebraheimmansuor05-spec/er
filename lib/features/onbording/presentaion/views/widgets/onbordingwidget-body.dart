import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/onbording/data/models/on-bordingModels.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBordingWidgetBody extends StatelessWidget {
  const OnBordingWidgetBody({
    super.key,
    required this.text,
    required this.controller,
    this.onPageChanged,
  });

  final String text;
  final PageController controller;
  final void Function(int)? onPageChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 650,
      child: PageView.builder(
        controller: controller,
        onPageChanged: onPageChanged,
        itemCount: onbordingData.length,
        itemBuilder: (context, index) {
          final data = onbordingData[index];
          return Column(
            children: [
              Image.asset(data.imagepath, height: 400, width: 334),
              const SizedBox(height: 10),
              SmoothPageIndicator(
                controller: controller,
                count: onbordingData.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: Colors.teal,
                  dotHeight: 10,
                  dotWidth: 10,
                  expansionFactor: 4,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                data.title,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                data.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
            ],
          );
        },
      ),
    );
  }
}
