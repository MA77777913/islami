import 'package:flutter/cupertino.dart';
import 'package:islami/models/sura_model.dart';
import 'package:islami/provider/most_provider.dart';
import 'package:islami/tabs/quran_tab/most_recently_List.dart';
import 'package:islami/tabs/quran_tab/search_field_widget.dart';
import 'package:islami/tabs/quran_tab/sura_list.dart';
import 'package:islami/utils/app_text_style.dart';

// import 'package:islami/utils/shared_prefe.dart';
import 'package:provider/provider.dart';

class QuranTapContent extends StatefulWidget {
  const QuranTapContent({super.key});

  @override
  State<QuranTapContent> createState() => _QuranTapContentState();
}

class _QuranTapContentState extends State<QuranTapContent> {
  List<SuraModel> filterList = [];
  late MostProvider mostProvider;

  @override
  void initState() {
    filterList = SuraModel.suraList;
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => mostProvider.loadMost(),
    );
  }

  onChanged(String text) {


    filterList = SuraModel.suraList.where((sura) {
      return sura.arabicQuranSura.contains(text) ||
          sura.englishQuranSura.contains(text);

    }).toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    mostProvider = context.watch<MostProvider>();
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * .05),
      child: Column(
        spacing: height * .02,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(top: 30),
            child: Center(
              child: Image.asset("asstes/image/img_header.png", width: 300),
            ),
          ),
          SearchFieldWidget(onChanged: onChanged),
          Text("Most Recently", style: AppTextStyle.bold16),
          MostRecentlyList(mostRecently: mostProvider.mostRecent),
          Text("Sura list", style: AppTextStyle.bold16),
          Expanded(child: SuraList(filterList: filterList)),
        ],
      ),
    );
  }
}
