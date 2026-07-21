
import 'package:flutter/material.dart';
import 'package:islami/models/sura_model.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_text_style.dart';

class MostRecentlyList extends StatelessWidget {
  final List<int> mostRecently;

  MostRecentlyList({super.key, required this.mostRecently});

  @override
  Widget build(BuildContext context) {
    if (mostRecently.isEmpty) {
      return SizedBox(
        height: MediaQuery
            .of(context)
            .size
            .height * .16,
        child: Center(
          child: Text(
            "Theres not most recnt sura", style: AppTextStyle.bold20grey,),
        ),
      );
    }

    return SizedBox(
      height: MediaQuery
          .of(context)
          .size
          .height * .16,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
          physics: ScrollPhysics(),
          itemBuilder: (context, index) {
         return MostItem(suraModel: SuraModel.suraList[mostRecently[index]]);
      }, separatorBuilder: (context,index) => const SizedBox(width: 10),
          itemCount: mostRecently.length
      ),
    );
  }
}

class MostItem extends StatelessWidget {
 final SuraModel suraModel;
   MostItem({super.key,required this.suraModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(suraModel.englishQuranSura, style: AppTextStyle.bold24,),
              Text(suraModel.arabicQuranSura, style: AppTextStyle.bold24,),
              Text("Verses ${suraModel.ayaNumber}", style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontFamily: "Janna LT"
              ),),
            ],
          ),
          SizedBox(width: 12,),
          Image.asset("asstes/image/img_most_recent.png"),
        ],
      ),
    );
  }
}


