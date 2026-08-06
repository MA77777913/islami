import 'package:flutter/material.dart';

class IntroImages extends StatelessWidget {
  final String image1;
  final String image2;

  const IntroImages({super.key, required this.image1, required this.image2});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: .center,
        children: [
          Container(
            padding: EdgeInsets.only(top: 10),
            child: Image.asset(image1, width: 300),
          ),
          const SizedBox(height: 20),
          Expanded(child: Image.asset(image2, width: 372)),
        ],
      ),
    );
  }
}
