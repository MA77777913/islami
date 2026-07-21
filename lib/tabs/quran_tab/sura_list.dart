import 'package:flutter/material.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/app_text_style.dart';
import 'package:islami/utils/shared_prefe.dart';
import 'package:provider/provider.dart';

import '../../models/sura_model.dart';
import '../../provider/most_provider.dart';

class SuraList extends StatelessWidget {
 final List<SuraModel> filterList;
  const SuraList({super.key,required this.filterList});

  @override
  Widget build(BuildContext context) {
    return filterList.isNotEmpty ? ListView.separated(
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        return  SuraItem(suraModel: filterList[index]);
      },
      separatorBuilder: (context, index) => const Divider(
        color: Colors.white,
        thickness: 1,
        height: 20,
        endIndent: 30,
        indent: 30,
      ),
      itemCount: filterList.length,
    ): Text("Theis is not have Sura",style: AppTextStyle.prim24,);
  }
}

class SuraItem extends StatelessWidget {
  final SuraModel suraModel;

  SuraItem({super.key, required this.suraModel});

  @override
  Widget build(BuildContext context) {
  final  mostProvider = context.read<MostProvider>();

    return InkWell(
      onTap: () async {
        await SharedPref.saveMostRecently(suraModel.index);
        await Navigator.of(context).pushNamed(
          AppRoutes.suraDetails,
          arguments: SuraModel.suraList[suraModel.index],
        );
        mostProvider.loadMost();
      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset("asstes/image/arabic-art-svgrepo-com 1.png"),
              Text("${suraModel.index + 1}", style: AppTextStyle.bold16),
            ],
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(suraModel.englishQuranSura, style: AppTextStyle.bold20),
              Text("Verses ${suraModel.ayaNumber}", style: AppTextStyle.bold14),
            ],
          ),
          Spacer(),
          Text(suraModel.arabicQuranSura, style: AppTextStyle.bold20),
        ],
      ),
    );
  }
}
