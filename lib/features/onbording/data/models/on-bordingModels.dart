import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/appassets.dart';

class OnbordingModels {
  final String imagepath;
  final String title;
  final String subtitle;
  final ElevatedButton? button;
  OnbordingModels({
    required this.imagepath,
    required this.title,
    required this.subtitle,
    this.button,
  });
}

List<OnbordingModels> onbordingData = [
  OnbordingModels(
    imagepath: Assets.imdgesWomen,
    title: 'Find Your Outfits',
    subtitle:
        'Confused about your outfit? Dont Worry! Find the best outfit here!',
  ),
  OnbordingModels(
    imagepath: Assets.imdgesMain,
    title: 'Your Style, Your Way',
    subtitle: 'Create your individual & unique style and look amazing everday',
  ),
  OnbordingModels(
    imagepath: Assets.imdgesDress,
    title: 'Look Good, Feel Good',
    subtitle:
        'Hating the clothes in your wardrobe? Explore hunderds of outfit ideas.',
  ),
];
