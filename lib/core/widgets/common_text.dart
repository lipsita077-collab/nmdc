/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'package:flutter/material.dart';

class CommonText extends StatelessWidget {
  final String text;

  // Text style properties
  final TextStyle? style;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final TextDecorationStyle? decorationStyle;
  final double? decorationThickness;
  final String? fontFamily;
  final List<String>? fontFamilyFallback;
  final double? letterSpacing;
  final double? wordSpacing;
  final double? height;
  final TextBaseline? textBaseline;
  final Paint? foreground;
  final Paint? background;

  // Text layout properties
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final Locale? locale;
  final bool? softWrap;
  final TextOverflow? overflow;
  final int? maxLines;
  final String? semanticsLabel;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final StrutStyle? strutStyle;
  final TextScaler? textScaler;

  // Selection properties
  final Color? selectionColor;

  const CommonText({
    super.key,
    required this.text,
    this.style,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.decoration,
    this.decorationColor,
    this.decorationStyle,
    this.decorationThickness,
    this.fontFamily,
    this.fontFamilyFallback,
    this.letterSpacing,
    this.wordSpacing,
    this.height,
    this.textBaseline,
    this.foreground,
    this.background,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.semanticsLabel,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.strutStyle,
    this.textScaler,
    this.selectionColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style?.copyWith(
        color: color ?? style?.color,
        fontSize: fontSize ?? style?.fontSize,
        fontWeight: fontWeight ?? style?.fontWeight,
        fontStyle: fontStyle ?? style?.fontStyle,
        decoration: decoration ?? style?.decoration,
        decorationColor: decorationColor ?? style?.decorationColor,
        decorationStyle: decorationStyle ?? style?.decorationStyle,
        decorationThickness: decorationThickness ?? style?.decorationThickness,
        fontFamily: fontFamily ?? style?.fontFamily,
        fontFamilyFallback: fontFamilyFallback ?? style?.fontFamilyFallback,
        letterSpacing: letterSpacing ?? style?.letterSpacing,
        wordSpacing: wordSpacing ?? style?.wordSpacing,
        height: height ?? style?.height,
        textBaseline: textBaseline ?? style?.textBaseline,
        foreground: foreground ?? style?.foreground,
        background: background ?? style?.background,
      ) ?? TextStyle(
        color: color ?? Theme.of(context).colorScheme.onSurface,
        fontSize: fontSize ?? 14,
        fontWeight: fontWeight ?? FontWeight.normal,
        fontStyle: fontStyle,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        decorationThickness: decorationThickness,
        fontFamily: fontFamily,
        fontFamilyFallback: fontFamilyFallback,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: height,
        textBaseline: textBaseline,
        foreground: foreground,
        background: background,
      ),
      textAlign: textAlign,
      textDirection: textDirection,
      locale: locale,
      softWrap: softWrap,
      overflow: overflow,
      maxLines: maxLines,
      semanticsLabel: semanticsLabel,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      strutStyle: strutStyle,
      textScaler: textScaler,
      selectionColor: selectionColor,
    );
  }
}
