import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/tabs/Radio_tap/radio_list.dart';
import 'package:islami/utils/app_assets.dart';
import 'package:islami/utils/app_colors.dart';

class RadioContent extends StatelessWidget {
  const RadioContent({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child:  Column(
          children: [
            SizedBox(height: 60),
            Center(
              child: Image.asset(AppAssets.header, width: 300),
            ),
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: TabBar(
                dividerHeight: 0,
                indicator: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: AppColors.dark,
                unselectedLabelColor: Colors.white,
                tabs: const [
                  Tab(text: "Radio"),
                  Tab(text: "Reciters"),
                ],
              ),
            ),

            Expanded(child: TabBarView(children: [

              ListView.separated(
                  itemBuilder: (context,index) {
                    return RadioList();
                  },
                  separatorBuilder:(context,index) =>  SizedBox(height: 10),
                  itemCount: 5
              ),       ListView.separated(
                  itemBuilder: (context,index) {
                    return RadioList();
                  },
                  separatorBuilder:(context,index) =>  SizedBox(height: 10),
                  itemCount: 5
              ),
            ])),
          ],
        ),
      );

  }
}
