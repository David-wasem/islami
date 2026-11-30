import 'package:flutter/material.dart';
import 'package:islami/app_colors.dart';
import 'package:islami/sura_card.dart';
import 'package:islami/sura_list.dart';
import 'package:islami/sura_list_item.dart';

class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50.0),
            SizedBox(
              width: double.infinity,
              child: Image.asset("assets/Islami_img.png", height: 170.0),
            ),
            SizedBox(height: 20.0),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20.0),
              child: TextField(
                style: TextStyle(color: AppColors.primaryWhite),
                cursorColor: AppColors.primaryColor,
                onTapUpOutside: (event) => FocusScope.of(context).unfocus(),
                decoration: InputDecoration(
                  hintText: "Sura Name",
                  hintStyle: TextStyle(color: AppColors.primaryWhite),
                  filled: true,
                  fillColor: const Color(0xB3202020),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: AppColors.primaryColor,
                      width: 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: AppColors.primaryColor,
                      width: 1.0,
                    ),
                  ),
                  prefixIcon: Image.asset(
                    "assets/quran_icon_search.png",
                    height: 15.0,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                "Most Recently",
                style: TextStyle(color: AppColors.primaryWhite, fontSize: 20.0),
              ),
            ),
            SizedBox(height: 20.0),
            SizedBox(
              height: 150.0,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: arabicQuranSuras.length,
                itemBuilder: (context, index) {
                  return SuraCard(
                    suraNameAr: arabicQuranSuras[index],
                    suraNameEn: englishQuranSurahs[index],
                    ayaNumber: int.parse(ayaNumber[index]),
                    imageAsset: "assets/Intro_1.png",
                  );
                },
              ),
            ),
            SizedBox(height: 20.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                "Suras List",
                style: TextStyle(color: AppColors.primaryWhite, fontSize: 20.0),
              ),
            ),
            SizedBox(height: 20.0),
            SizedBox(
              height: 150.0,
              child: ListView.separated(
                separatorBuilder: (context, index) => Divider(
                  color: AppColors.primaryWhite,
                  thickness: 1,
                  indent: 50,
                  endIndent: 50,
                ),
                padding: EdgeInsets.zero,
                scrollDirection: Axis.vertical,
                itemCount: arabicQuranSuras.length,
                itemBuilder: (context, index) {
                  return SuraListItem(
                    index: index + 1,
                    arabicSura: arabicQuranSuras[index],
                    englishSura: englishQuranSurahs[index],
                    ayaNumber: ayaNumber[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
