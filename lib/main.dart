import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/SharedPreferences/shared_preferences.dart';
import 'package:islami/provider/most_provider.dart';
import 'package:islami/screens/inro_screen.dart';
import 'package:islami/screens/main_layout.dart';
import 'package:islami/screens/sura_details_screen.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/app_text_style.dart';
import 'package:provider/provider.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPrefe.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MostProvider(),
      child: MaterialApp(
        title: "islami",
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.dark,
          appBarTheme: AppBarTheme(
            backgroundColor:AppColors.dark,
            centerTitle: true,
            foregroundColor: AppColors.primary,
            titleTextStyle: AppTextStyle.prim20,
          ),
          textTheme:TextTheme(
            headlineMedium: TextStyle(
              fontFamily: "Janna LT",
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        debugShowCheckedModeBanner: false,
        initialRoute:SharedPrefe.isFirstTimes()  ?
        AppRoutes.introductionScreen :AppRoutes.mainLayOut ,
        routes: {
          AppRoutes.mainLayOut: (_) => MainLayout(),
          AppRoutes.suraDetails: (_) => SuraDetailsScreen(),
          AppRoutes.introductionScreen: (_) => InroScreen(),
        },
      ),
    );
  }
}
