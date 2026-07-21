import 'package:islami/models/quran_resources.dart';

class SuraModel {
  String arabicQuranSura;
  String englishQuranSura;
  String ayaNumber;
  int index;

  SuraModel({
    required this.index,
    required this.arabicQuranSura,
    required this.ayaNumber,
    required this.englishQuranSura,
  });

  static List<SuraModel> suraList = List.generate(
    114,
    (index) => SuraModel(
      index: index,
      arabicQuranSura: QuranResources.arabicQuranSura[index],
      ayaNumber: QuranResources.ayaNumber[index],
      englishQuranSura: QuranResources.englishQuranSura[index],
    ),
  );
}
