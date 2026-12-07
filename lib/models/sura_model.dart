import 'package:flutter/services.dart';
import 'package:islami/sura_list.dart';

class SuraModel {
  String arabicName;
  String englishName;
  String ayaNumbers;
  String contentInOneLine = '';
  int index;
  bool isContentLoading = false;
  late final Future<void> contentLoading;
  List<String> contentList = [];

  SuraModel({
    required this.arabicName,
    required this.englishName,
    required this.ayaNumbers,
    required this.index,
  }) {
    contentLoading = loadContent();
  }

  Future<void> loadContent() async {
    isContentLoading = true;
    try {
      contentInOneLine = await rootBundle.loadString(
        'assets/suras/${index + 1}.txt',
      );
      contentList = contentInOneLine.split('\n');
      contentList.removeWhere((line) => line.trim().isEmpty);
    } finally {
      isContentLoading = false;
    }
  }

  SuraModel.fromIndex({required int index})
    : this(
        arabicName: arabicQuranSuras[index],
        englishName: englishQuranSurahs[index],
        ayaNumbers: ayaNumber[index],
        index: index,
      );

  int get ayaCount => contentList.length;

  String indexedVerses() {
    String result = "";
    int ayaIndex = 1;
    for (var line in contentList) {
      if (line.isNotEmpty) {
        result += "[$ayaIndex] $line ";
      }
      ayaIndex++;
    }
    return result;
  }
}
