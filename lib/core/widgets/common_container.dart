/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'package:flutter/material.dart';

class CommonContainer extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final BoxConstraints? constraints;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Decoration? decoration;
  final AlignmentGeometry? alignment;
  final BoxDecoration? foregroundDecoration;
  final Clip clipBehavior;
  final Matrix4? transform;
  final AlignmentGeometry? transformAlignment;

  const CommonContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.constraints,
    this.padding,
    this.margin,
    this.color,
    this.decoration,
    this.alignment,
    this.foregroundDecoration,
    this.clipBehavior = Clip.none,
    this.transform,
    this.transformAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      constraints: constraints,
      padding: padding,
      margin: margin,
      color: decoration == null ? color : null,
      decoration: decoration,
      alignment: alignment,
      foregroundDecoration: foregroundDecoration,
      clipBehavior: clipBehavior,
      transform: transform,
      transformAlignment: transformAlignment,
      child: child,
    );
  }
}
