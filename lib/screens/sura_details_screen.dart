import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/models/sura_model.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_text_style.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> suraVerses = [];
  late SuraModel suraModel;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => readLaedSura(suraModel.index),
    );
  }

  @override
  Widget build(BuildContext context) {
    suraModel = ModalRoute.of(context)!.settings.arguments as SuraModel;
    return Scaffold(
      appBar: AppBar(title: Text(suraModel.englishQuranSura)),
      body: Stack(
        children: [
          // Image.asset(
          //   "asstes/image/sura-details.png",
          //   fit: BoxFit.fill,
          //   width: 60,
          //   height: 60,
          // ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    textAlign: TextAlign.center,
                    suraModel.arabicQuranSura,
                    style: AppTextStyle.prim24,
                  ),
                  Visibility(
                    visible: suraVerses.isNotEmpty,
                    replacement: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    ),
                    child: Text.rich(
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      TextSpan(
                        children: [
                          for (int i = 0; i < suraVerses.length; i++) ...[
                            TextSpan(
                              text: suraVerses[i],
                              style: AppTextStyle.prim24,
                            ),
                            TextSpan(
                              text: "{${i + 1}}",
                              style: AppTextStyle.bold20grey,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  readLaedSura(int index) async {
    // await  Future.delayed(Duration(seconds: 5));
    String suraContent = await rootBundle.loadString(
      "asstes/files/sura/${index + 1}.txt",
    );
    setState(() {
      suraVerses = suraContent.trim().split("\n");
    });
  }
}
