import 'package:flutter/material.dart';
import 'package:islami/app_colors.dart';
import 'package:islami/models/sura_model.dart';

class SuraListItem extends StatelessWidget {
  final SuraModel suraModel;
  final void Function(SuraModel) onClick;
  const SuraListItem({
    super.key,
    required this.suraModel,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          Image.asset("assets/images/index_logo.png", width: 52),
          Text(
            "${suraModel.index + 1}",
            style: TextStyle(fontSize: 18, color: AppColors.primaryWhite),
          ),
        ],
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Text(
          suraModel.englishName,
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
          "${suraModel.ayaNumbers} Verses",
          style: TextStyle(fontSize: 14, color: AppColors.primaryWhite),
        ),
      ),
      trailing: Column(
        children: [
          Expanded(
            child: Text(
              suraModel.arabicName,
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
      onTap: () => onClick(suraModel),
    );
  }
}
