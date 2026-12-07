import 'package:flutter/material.dart';
import 'package:islami/app_colors.dart';
import 'package:islami/models/sura_model.dart';
import 'package:islami/screens/details_screen.dart';
import 'package:islami/sura_card.dart';
import 'package:islami/sura_list.dart';
import 'package:islami/sura_list_item.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  List<SuraCard> mostRecent = [];
  @override
  Widget build(BuildContext context) {
    void navigate(SuraModel suraModel) {
      Navigator.pushNamed(
        context,
        DetailsScreen.routeName,
        arguments: suraModel,
      );
      setState(() {
        bool isAlreadyAdded = mostRecent.any(
          (card) => card.suraModel.index == suraModel.index,
        );
        if (!isAlreadyAdded) {
          mostRecent.add(
            SuraCard(
              suraModel: suraModel,
              imageAsset: "assets/images/Intro_1.png",
            ),
          );
        }
      });
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30.0),
          SizedBox(
            width: double.infinity,
            child: Image.asset(
              "assets/images/Islami_img.png",
              height: 140.0,
              width: 300,
            ),
          ),
          SizedBox(height: 20.0),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20.0),
            height: 60,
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
                  "assets/images/quran_icon_search.png",
                  height: 15.0,
                ),
              ),
            ),
          ),
          SizedBox(height: 15.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              "Most Recently",
              style: TextStyle(color: AppColors.primaryWhite, fontSize: 20.0),
            ),
          ),
          SizedBox(height: 10.0),
          SizedBox(
            height: 150.0,
            child: (mostRecent.isEmpty)
                ? Center(
                    child: Text(
                      "No Recent Sura",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 20,
                      ),
                    ),
                  )
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: mostRecent.length,
                    itemBuilder: (context, index) {
                      return mostRecent[index];
                    },
                  ),
          ),
          SizedBox(height: 10.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              "Suras List",
              style: TextStyle(color: AppColors.primaryWhite, fontSize: 20.0),
            ),
          ),
          SizedBox(height: 10.0),
          Expanded(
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
                  suraModel: SuraModel.fromIndex(index: index),
                  onClick: navigate,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
