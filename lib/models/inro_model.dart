import 'package:flutter/cupertino.dart';
import 'package:islami/utils/app_assets.dart';
import 'package:islami/widgets/IntroImages.dart';

class IntroModel {
  final String title;
  final String? body;
  final Widget image;

  IntroModel({required this.title, this.body, required this.image});

  static List<IntroModel> introList = [
    IntroModel(
      title: "Welcome To Islmi App",
      image: IntroImages(image1: AppAssets.header, image2: AppAssets.image1),
    ),
    IntroModel(
      title: "Welcome To Islmi ",
      image: IntroImages(image1: AppAssets.header, image2: AppAssets.image2),
      body:
          "We Are Very Excited To Have You In Our CommunityWe Are Very Excited To Have You In Our Community",
    ),
    IntroModel(
      title: "Reading the Quran",
      image: IntroImages(image1: AppAssets.header, image2: AppAssets.image3),
      body:
          "Read, and your Lord is the Most Generous",
    ),


    IntroModel(
      title: "Bearish",
      image: IntroImages(image1: AppAssets.header, image2: AppAssets.image4),
      body:
          "Praise the name of your Lord, the Most High",
    ),
    IntroModel(
      title: "Holy Quran Radio",
      image: IntroImages(image1: AppAssets.header, image2: AppAssets.image5),
      body:
      "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];
}
