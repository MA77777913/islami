import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/utils/app_assets.dart';

class SabhaContent extends StatefulWidget {
  const SabhaContent({super.key});

  @override
  State<SabhaContent> createState() => _SabhaContentState();
}

class _SabhaContentState extends State<SabhaContent> {
  double turns = 0;
  int countar = 0;
  List<String> azkar = ["سبحان الله", "الحمدالله", " الله اكبر"];
  int azkarIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .center,
      children: [
        SizedBox(height: 60),
        Center(child: Image.asset(AppAssets.header, width: 300)),
        SizedBox(height: 30),

        Text(
          "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
          style: TextStyle(fontSize: 40, color: Colors.white),
        ),
        SizedBox(height: 20),

        InkWell(
          onTap: onSabha,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 80),
                child: AnimatedRotation(
                  turns: turns,
                  duration: const Duration(milliseconds: 200),
                  child: Image.asset(AppAssets.sebhaio, width: 379),
                ),
              ),

              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(AppAssets.sebhaio2, width: 145),
                ),
              ),

              Positioned(
                top: 220,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    azkar[azkarIndex].toString(),
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 110,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    countar.toString(),
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  onSabha() {
    setState(() {
      countar++;
      turns += 0.04;
      if (countar == 33) {
        countar = 0;

        if (azkarIndex < azkar.length - 1) {
          azkarIndex++;
        } else {
          azkarIndex = 0;
        }
      }
    });
  }
}
