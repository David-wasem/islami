import 'package:flutter/material.dart';
import 'package:islami/app_colors.dart';

class SuraListItem extends StatelessWidget {
  final int index;
  final String arabicSura;
  final String englishSura;
  final String ayaNumber;
  const SuraListItem({
    super.key,
    required this.index,
    required this.arabicSura,
    required this.englishSura,
    required this.ayaNumber,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          Image.asset("assets/index_logo.png", width: 52),
          Text(
            "$index",
            style: TextStyle(fontSize: 18, color: AppColors.primaryWhite),
          ),
        ],
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Text(
          englishSura,
          style: TextStyle(
            fontSize: 20,
            color: AppColors.primaryWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Text(
          "$ayaNumber Verses",
          style: TextStyle(fontSize: 14, color: AppColors.primaryWhite),
        ),
      ),
      trailing: Column(
        children: [
          Expanded(
            child: Text(
              arabicSura,
              style: TextStyle(
                fontSize: 20,
                color: AppColors.primaryWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(child: SizedBox()),
        ],
      ),
    );
  }
}
