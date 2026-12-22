/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */


import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CommonCard extends StatelessWidget {
  final Widget? child;
  final double borderRadius;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double elevation;
  final double? height;
  final double? width;
  final Decoration? decoration;
  final BoxConstraints? constraints;
  final Alignment? alignment;
  final Color? color;

  const CommonCard({
    super.key,
    this.child,
    this.padding,
    this.margin,
    this.borderRadius = 12.0,
    this.elevation = 0.0,
    this.height,
    this.width,
    this.decoration,
    this.constraints,
    this.alignment,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      alignment: alignment,
      padding: padding ?? EdgeInsets.zero,
      margin: margin ?? EdgeInsets.zero,
      constraints: constraints,
      color: color,
      decoration: decoration ?? ShapeDecoration(
        color: AppColors.weighTrackWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        shadows: elevation > 0
            ? [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: elevation,
            offset: Offset(0, elevation / 2),
          ),
        ]
            : [],
      ),
      child: child,
    );
  }
}