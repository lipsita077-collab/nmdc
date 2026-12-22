/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'package:flutter/material.dart';
import 'package:nmdc/core/widgets/common_container.dart';
import 'package:nmdc/core/widgets/common_text.dart';

import '../constants/app_colors.dart';
import '../constants/app_images.dart';
import '../utils/font_manager.dart';
import '../utils/utility.dart';
import 'common_image.dart';

enum ButtonType { singleButton, doubleButton }

// ignore: must_be_immutable
class CommonButton extends StatelessWidget {
  final String title;
  final Color? titleColor;
  final Function()? onPressed;
  final String secTitle;
  final Function()? onPressedSec;
  final String? image;
  final bool isImageFirst;
  final String? secImage;
  final bool secIsImageFirst;
  final Color? color;
  final ButtonType type;
  final Color? buttonColor;
  Color? iconColor;
  final bool? isOutlined;
  final double? vPadding;
  final double? hPadding;
  final double? fImageH;
  final double? fontSize;
  final double? iconTSpace;
  final double? iconBPadding;
  final FontWeight? fontWeight;

  /// Single Button Constructor
  CommonButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.image,
    this.titleColor,
    this.isImageFirst = true,
    this.buttonColor,
    this.color,
    this.isOutlined = false,
    this.vPadding,
    this.hPadding,
    this.fontSize,
    this.fImageH,
    this.iconTSpace,
    this.fontWeight,
    this.iconColor,
  }) : type = ButtonType.singleButton,
        secTitle = "",
        onPressedSec = null,
        secImage = null,
        iconBPadding = 0,
        secIsImageFirst = true;

  /// Double Button Constructor
  CommonButton.double({
    super.key,
    required this.title,
    required this.onPressed,
    required this.secTitle,
    required this.onPressedSec,
    this.image,
    this.isImageFirst = true,
    this.secImage,
    this.secIsImageFirst = true,
    this.color,
    this.fImageH,
    this.isOutlined = true,
    this.vPadding,
    this.hPadding,
    this.fontSize,
    this.iconTSpace,
    this.fontWeight,
  }) : type = ButtonType.doubleButton,
        iconBPadding = 0,
        titleColor = null,
        buttonColor = null;

  CommonButton.header({
    super.key,
    required this.title,
    required this.onPressed,
    this.secTitle = "",
    this.onPressedSec,
    this.image,
    this.isImageFirst = true,
    this.iconTSpace,
    this.buttonColor = AppColors.weighTrackClassContainerColor,
    this.titleColor = AppColors.weighTrackGrey,
    this.fontWeight,
    this.color = AppColors.weighTrackClassContainerColor,
    this.fImageH = 18,
    this.isOutlined = false,
    this.vPadding = 6,
    this.hPadding = 10,
    this.fontSize = FontSize.s14,
  }) : type = ButtonType.singleButton,
        iconBPadding = 0,
  // titleColor = AppColors.weighTrackGrey,
        secIsImageFirst = false,
        secImage = null;

  CommonButton.addButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.iconTSpace = 0,
    this.fImageH = 12,
    this.vPadding = 12,
    this.hPadding = 10,
    this.onPressedSec,
    this.image,
    this.isImageFirst = true,
    this.buttonColor = AppColors.weighTrackOrange,
    this.titleColor = AppColors.weighTrackWhite,
    this.fontWeight,
    this.color = AppColors.weighTrackClassContainerColor,
    this.isOutlined = false,
    this.fontSize = FontSize.s12,
  }) : type = ButtonType.singleButton,
        iconBPadding = 0,
        secTitle = "",
        secIsImageFirst = false,
        secImage = null;

  Color get buttonCol => buttonColor ?? color ?? AppColors.weighTrackOrange;

  Color textColor(bool isOutlined) {
    final baseColor = isOutlined == true ? buttonCol : AppColors.weighTrackWhite;

    return baseColor;
  }

  @override
  Widget build(BuildContext context) {
    if (type == ButtonType.singleButton) return _buildButton(isOutlined ?? false, onPressed, title, image, isImageFirst);
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildButton(true, onPressed, title, image, isImageFirst),
        10.SW,
        _buildButton(false, onPressedSec, secTitle, secImage, secIsImageFirst),
      ],
    );
  }

  Widget _buildButton(
      bool isOutlined,
      Function()? onPressed,
      String title,
      String? image,
      bool isImageFirst,
      ) {
    return InkWell(
      onTap: onPressed,
      splashColor: buttonCol.withValues(alpha: 0.3),
      highlightColor: buttonCol.withValues(alpha: 0.3),
      borderRadius: BorderRadius.circular(5),
      child: CommonContainer(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: !isOutlined ? buttonCol : null,
          border: Border.all(width: .8, color: buttonCol),
        ),
        alignment: Alignment.center,
        margin: const EdgeInsets.all(5),
        padding: EdgeInsets.symmetric(vertical: vPadding ?? 7, horizontal: hPadding ?? 16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image != null && isImageFirst)
              Padding(
                padding: EdgeInsets.only(right: iconTSpace ?? 3, bottom: iconBPadding ?? 0),
                child: CommonImage(image,
                    height: fImageH ?? 16, width: 16, color: iconColor ?? titleColor ?? textColor(isOutlined)),
              ),
            CommonText(
              text: title,
              color: titleColor ?? textColor(isOutlined),
              fontWeight: fontWeight ?? FontWeight.w600,
              fontSize: fontSize ?? FontSize.s12,
            ),
            if (image != null && !isImageFirst)
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: CommonImage(image, height: 16, width: 16, color: titleColor ?? textColor(isOutlined)),
              ),
          ],
        ),
      ),
    );
  }
}