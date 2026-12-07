import 'package:flutter/material.dart';
import 'package:islami/app_colors.dart';

class AyaItem extends StatefulWidget {
  final int index;
  final String content;
  const AyaItem({
    super.key,
    required this.index,
    required this.content,
  });

  @override
  State<AyaItem> createState() => _AyaItemState();
}

class _AyaItemState extends State<AyaItem> {
  bool isPressed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isPressed = !isPressed;
        });
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: (isPressed) ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.primaryColor, width: 1),
        ),
        width: double.infinity,
        child: Text(
          "[${widget.index + 1}] ${widget.content}",
          style: TextStyle(
            fontSize: 18,
            color: (isPressed)
                ? AppColors.primaryBlack
                : AppColors.primaryColor,
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }
}
