import 'package:flutter/material.dart';
import 'package:islami/models/tap_info.dart';
import 'package:islami/tabs/Radio_tap/radio_content.dart';
import 'package:islami/tabs/quran_tab/quran_tap_content.dart';
import 'package:islami/tabs/sabha_tab/sabha_content.dart';
import 'package:islami/utils/app_assets.dart';
import 'package:islami/utils/app_colors.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;
  List<TapInfo> tabs = [
    TapInfo(
      label: "Quran",
      backgroundImage: "asstes/image/Background.png",
      content: const  QuranTapContent(),
      iconPath: "asstes/image/quran.png",
    ),
    TapInfo(
      label: "Hadith",
      backgroundImage: "asstes/image/Background.png",
      content: Container(),
      iconPath: "asstes/image/hadith.png",
    ),
    TapInfo(
      label: "Sebha",
      backgroundImage: AppAssets.sebhaioBack,
      content: SabhaContent(),
      iconPath: "asstes/image/Sebha.png",
    ),
    TapInfo(
      label: "Radio",
      backgroundImage: AppAssets.radioBack,
      content: RadioContent(),
      iconPath: "asstes/image/Radio.png",
    ),
    TapInfo(
      label: "Time",
      backgroundImage: "asstes/image/Background.png",
      content: Container(),
      iconPath: "asstes/image/Time.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedIndex: selectedIndex,
        backgroundColor: AppColors.primary,
        indicatorColor: AppColors.dark.withValues(alpha: .6),
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        labelTextStyle: WidgetStateProperty.all(TextStyle(color: Colors.white)),
        destinations: List.generate(
          tabs.length,
          (index) => NavigationDestination(
            icon: ImageIcon(AssetImage(tabs[index].iconPath)),
            label: tabs[index].label,
            selectedIcon: ImageIcon(
              AssetImage(tabs[index].iconPath),
              color: Colors.white,
            ),
          ),
        ),
      ),
      body:Stack(
        children: [

          Image.asset(

            tabs[selectedIndex].backgroundImage,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          tabs[selectedIndex].content,
        ],
      )


    );
  }
}
