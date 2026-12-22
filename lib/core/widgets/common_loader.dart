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

class CommonLoader extends StatelessWidget {
  final Color? color;
  final double size;
  final double strokeWidth;
  final Color? backgroundColor;
  final bool showOverlay;
  final String? message;

  const CommonLoader({
    super.key,
    this.color,
    this.size = 35,
    this.strokeWidth = 3,
    this.backgroundColor,
    this.showOverlay = false,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    final loader = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            color: color ?? Theme.of(context).colorScheme.primary,
            strokeWidth: strokeWidth,
          ),
        ),
        if (message != null) ...[
          const SizedBox(height: 12),
          CommonText(
            text: message!,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ],
    );

    if (!showOverlay) {
      return Center(child: loader);
    }

    return CommonContainer(
      color: backgroundColor ?? Colors.black26,
      alignment: Alignment.center,
      child: loader,
    );
  }
}
