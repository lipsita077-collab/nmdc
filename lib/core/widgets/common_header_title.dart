/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'package:flutter/material.dart';
import 'package:nmdc/core/widgets/common_card.dart';

import '../constants/app_colors.dart';

class CommonHeaderTitle extends StatelessWidget {
  final String title;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final String? fontFamily;
  final int? maxLines;
  final TextAlign? textAlign;
  final bool? underline;

  const CommonHeaderTitle({
    super.key,
    required this.title,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.fontFamily,
    this.maxLines,
    this.textAlign,
    this.underline,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(
          title,
          maxLines: maxLines,
          style: TextStyle(
            overflow: TextOverflow.ellipsis,
            fontSize: fontSize,
            fontFamily: "Gilroy",
            fontWeight: fontWeight ?? FontWeight.w600,
            color: color ?? AppColors.weighTrackBlack,
          ),
          overflow: TextOverflow.ellipsis,
          textAlign: textAlign ?? TextAlign.start,
        ),
        if (underline == true)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CommonCard(
              height: 1, // Thickness of the underline
              color: color ?? AppColors.weighTrackBlack,
            ),
          ),
      ],
    );
  }
}
