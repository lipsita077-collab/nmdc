/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nmdc/core/widgets/common_header_title.dart';

import '../constants/app_colors.dart';
import '../utils/font_manager.dart';
import '../utils/utility.dart';

class CommonTextFiled extends StatelessWidget {
  final TextEditingController? textController;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final String? Function(String?)? validation;
  final bool? hasDateFormatter;
  final bool? hasTimeFormatter;
  final bool? readOnly;
  final TextInputType? textInputType;
  final int? maxLength;
  final String? hintText;
  final BorderRadius? borderRadius;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FocusNode? focusNode;
  final IconData? icon;
  final Color? borderColor;
  final Color? textColor;
  final double? textFontSize;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;
  final EdgeInsetsGeometry? contentPadding;
  final bool? isEnabled;
  final Color? color;
  final Color? labelColor;
  final Color? titleColor;
  final double? width;
  final TextStyle? hintStyle;
  final String? titleName;
  final int? maxLines;
  final bool? isSideText;
  final bool? isBorder;
  final Color? filledColor;
  final Color? errorBorder;
  final double? titleFontSize;
  final String? labelText;
  final String? initialValue;
  final bool? enableInteractiveSelection;
  final void Function(String)? onFieldSubmitted;
  final List<TextInputFormatter>? inputFormatters;
  final double? labelFontSize;
  final double? borderWidth;
  final double? ddHeight;
  final bool isSymbolRequired;
  final double? errorBorderWidth;
  final bool obscureText;
  final Color? focusedBorderColor;
  final Color? disabledBorderColor;
  final Color? errorBorderColor;
  final double? focusedBorderWidth;
  final double? focusedErrorBorderWidth;
  final TextCapitalization? textCapitalization;

  const CommonTextFiled({
    super.key,
    this.textController,
    this.onTap,
    this.onEditingComplete,
    this.validation,
    this.color,
    this.labelColor,
    this.titleColor,
    this.hasDateFormatter = false,
    this.hasTimeFormatter = false,
    this.readOnly = false,
    this.onChanged,
    this.textInputType,
    this.maxLength,
    this.hintText,
    this.borderRadius,
    this.prefixIcon,
    this.suffixIcon,
    this.focusNode,
    this.icon,
    this.textAlign,
    this.fontWeight,
    this.contentPadding,
    this.width,
    this.isEnabled,
    this.hintStyle,
    this.titleName,
    this.maxLines,
    this.isSideText = false,
    this.isBorder,
    this.filledColor,
    this.titleFontSize,
    this.labelText,
    this.enableInteractiveSelection,
    this.onFieldSubmitted,
    this.initialValue,
    this.inputFormatters,
    this.labelFontSize,
    this.borderColor,
    this.borderWidth,
    this.ddHeight,
    this.errorBorder,
    this.errorBorderWidth,
    this.textColor,
    this.textFontSize,
    this.isSymbolRequired = false,
    this.obscureText = false,
    this.focusedBorderColor,
    this.disabledBorderColor,
    this.errorBorderColor,
    this.focusedBorderWidth,
    this.focusedErrorBorderWidth,
    this.textCapitalization,
  });

  @override
  Widget build(BuildContext context) {
    return isSideText == false
        ? Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (titleName != '') _titleWidget(),
        if (titleName != '')  7.SH,
        _textFieldWidget(context),
      ],
    )
        : Row(
      children: [
        if (titleName != '') Expanded(child: _titleWidget()),
        if (titleName != '') 12.SW,
        Expanded(
          child: _textFieldWidget(context),
        ),
      ],
    );
  }

  Widget _titleWidget() {
    return Row(
      children: [
        Flexible(
          child: CommonHeaderTitle(
            title: titleName ?? '',
            fontWeight: /*textFontWeight ??*/ FontWeight.w500,
            fontSize: titleFontSize ?? FontSize.s14,
            color: titleColor ?? AppColors.weighTrackTextGreyColor,
          ),
        ),
        if (isSymbolRequired)
          CommonHeaderTitle(
            title: '*',
            fontWeight: /*textFontWeight ??*/ FontWeight.w500,
            fontSize: titleFontSize ?? FontSize.s14,
            color: AppColors.weighTrackRed,
          ),
      ],
    );
  }


  Widget _textFieldWidget(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(10);

    final normalBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(
        color: isBorder == true
            ? borderColor ?? AppColors.weighTrackAdminGrey
            : Colors.transparent,
        width: borderWidth ?? 1,
      ),
    );

    final focusedBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(
        color: focusedBorderColor ?? Colors.deepPurple,
        width: focusedBorderWidth ?? 1.5,
      ),
    );

    final disabledBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(
        color: disabledBorderColor ?? Colors.grey.shade300,
        width: borderWidth ?? 1,
      ),
    );

    final errorOutlineBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(
        color: errorBorderColor ?? errorBorder ?? Colors.red,
        width: errorBorderWidth ?? 1,
      ),
    );

    final focusedErrorBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(
        color: errorBorderColor ?? errorBorder ?? Colors.red,
        width: focusedErrorBorderWidth ?? 1.5,
      ),
    );

    return SizedBox(
      height: ddHeight,
      child: TextFormField(
        maxLines: obscureText ? 1 : (maxLines ?? 1),
        readOnly: readOnly ?? false,
        onTap: onTap,
        obscureText: obscureText,
        initialValue: textController == null ? initialValue : null,
        onFieldSubmitted: onFieldSubmitted,
        enabled: isEnabled ?? true,
        maxLength: maxLength,
        onChanged: onChanged,
        validator: validation,
        onEditingComplete: onEditingComplete,
        textAlign: textAlign ?? TextAlign.start,
        controller: textController,
        textCapitalization: textCapitalization ?? TextCapitalization.none,
        focusNode: focusNode,
        keyboardType: textInputType ??
            ((hasDateFormatter == true || hasTimeFormatter == true)
                ? TextInputType.datetime
                : TextInputType.text),
        inputFormatters: inputFormatters,
        cursorColor: const Color(0xff102437),
        style: TextStyle(
          color: textColor ?? AppColors.weighTrackTextColor,
          fontSize: textFontSize ?? FontSize.s14,
          fontWeight: fontWeight ?? FontWeight.w500,
          fontFamily: "Gilroy",
        ),
        enableInteractiveSelection:
        enableInteractiveSelection ?? true,
        autofocus: false,
        decoration: InputDecoration(
          labelText: labelText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          hoverColor: Colors.transparent,
          isDense: true,
          errorMaxLines: 2,
          hintText: hintText,
          labelStyle: TextStyle(
            color: labelColor ?? AppColors.weighTrackTextColor,
            fontFamily: "Gilroy",
            fontSize: labelFontSize ?? FontSize.s12,
            fontWeight: FontWeight.w500,
          ),
          hintStyle: hintStyle ??
              const TextStyle(
                color: AppColors.weighTrackTextGreyColor,
                fontWeight: FontWeight.w500,
                fontSize: FontSize.s14,
                fontFamily: 'Gilroy',
              ),
          errorStyle: const TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.w500,
            fontSize: 12,
            fontFamily: 'Gilroy',
          ),
          contentPadding: contentPadding ??
              const EdgeInsets.symmetric(
                vertical: 9,
                horizontal: 16,
              ),
          filled: true,
          fillColor: filledColor ?? AppColors.weighTrackWhite,

          border: normalBorder,
          enabledBorder: normalBorder,
          focusedBorder: focusedBorder,
          disabledBorder: disabledBorder,
          errorBorder: errorOutlineBorder,
          focusedErrorBorder: focusedErrorBorder,
        ),
      ),
    );
  }

}