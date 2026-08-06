import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/SharedPreferences/shared_preferences.dart';
import 'package:islami/models/inro_model.dart';
import 'package:islami/screens/main_layout.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_routes.dart';

class InroScreen extends StatelessWidget {
  const InroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  IntroductionScreen(
      pages: IntroModel.introList.map((intro) {
        return PageViewModel(
          titleWidget: Center(
            child:Text(
              intro.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
          bodyWidget: Center(
            child: Text(intro.body ?? "",
              textAlign: TextAlign.center,
              style:  TextStyle(
                fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
            ),
          ),
            image:intro.image,



          decoration: PageDecoration(
            imageFlex: 6,
            bodyFlex: 2,
            titleTextStyle: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
            bodyTextStyle: TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          )
        );
      }).toList(),

      showSkipButton: false,
      showBackButton: true,
      back: const Text(
        "Back",
        style: TextStyle(
          color: AppColors.primary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),

      next: Text("Next", style: TextStyle(
        color: AppColors.primary,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),),


      done: const Text(
        "Finish",
        style: TextStyle(
          color: AppColors.primary,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      onDone: () {
        SharedPrefe.saveIntro();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => MainLayout(),
          ),
        );
      },

      onSkip: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => MainLayout(),
          ),
        );
      },
      dotsDecorator: DotsDecorator(
        size: const Size(10, 10),
        activeSize: const Size(22, 10),
        activeColor: AppColors.primary,
        color: Colors.grey,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),


    );
  }
}
