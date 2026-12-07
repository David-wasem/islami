import 'package:flutter/material.dart';
import 'package:islami/app_colors.dart';
import 'package:islami/models/sura_model.dart';

class SuraCard extends StatelessWidget {
  final SuraModel suraModel;
  final String imageAsset;
  const SuraCard({
    super.key,
    required this.suraModel,
    required this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.0),
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      width: 280.0,
      height: 150.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        color: AppColors.primaryColor,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  suraModel.englishName,
                  style: TextStyle(
                    color: AppColors.primaryBlack,
                    fontSize: 22.0,
                  ),
                ),
                Text(
                  suraModel.arabicName,
                  style: TextStyle(
                    color: AppColors.primaryBlack,
                    fontSize: 22.0,
                  ),
                ),
                Text(
                  "${suraModel.ayaNumbers} Verses",
                  style: TextStyle(
                    color: AppColors.primaryBlack,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Image.asset(
              color: AppColors.primaryBlack,
              imageAsset,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
