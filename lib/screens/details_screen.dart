import 'package:flutter/material.dart';
import 'package:islami/app_colors.dart';
import 'package:islami/aya_item.dart';
import 'package:islami/models/sura_model.dart';

class DetailsScreen extends StatefulWidget {
  static const String routeName = "details_screen";
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  bool isSwitched = false;
  @override
  Widget build(BuildContext context) {
    SuraModel args = ModalRoute.of(context)!.settings.arguments as SuraModel;

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Positioned.fill(child: ColoredBox(color: AppColors.primaryBlack)),
        Image.asset("assets/images/details_bg.png", width: double.infinity),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Text(
              args.englishName,
              style: TextStyle(color: AppColors.primaryColor, fontSize: 24),
            ),
            centerTitle: true,
            iconTheme: IconThemeData(color: AppColors.primaryColor),
          ),
          body: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                Text(
                  args.arabicName,
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 60),
                SizedBox(
                  height: 440,
                  child: args.isContentLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                          ),
                        )
                      : isSwitched
                      ? SingleChildScrollView(
                          child: Text(
                            args.indexedVerses(),
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: 18,
                              height: 3,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: args.ayaCount,
                          itemBuilder: (context, index) {
                            return AyaItem(
                              index: index,
                              content: args.contentList[index],
                            );
                          },
                        ),
                ),
                SizedBox(height: 40),
                SizedBox(
                  width: 280,
                  child: SegmentedButton<bool>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment<bool>(
                        value: false,
                        label: Text("Verses"),
                        icon: Icon(Icons.format_list_numbered),
                      ),
                      ButtonSegment<bool>(
                        value: true,
                        label: Text("Sura"),
                        icon: Icon(Icons.article_outlined),
                      ),
                    ],
                    selected: {isSwitched},
                    onSelectionChanged: (selected) {
                    setState(() {
                        isSwitched = selected.first;
                    });
                  },
                    style: ButtonStyle(
                      minimumSize: const WidgetStatePropertyAll(Size(0, 48)),
                      padding: const WidgetStatePropertyAll(
                        EdgeInsets.symmetric(horizontal: 12),
                      ),
                      side: WidgetStatePropertyAll(
                        BorderSide(color: AppColors.primaryColor),
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      foregroundColor: WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.selected)) {
                          return AppColors.primaryBlack;
                        }
                        return AppColors.primaryColor;
                      }),
                      backgroundColor: WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.selected)) {
                          return AppColors.primaryColor;
                        }
                        return Colors.transparent;
                      }),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
