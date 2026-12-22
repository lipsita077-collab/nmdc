/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/app_colors.dart';

class CommonImage extends StatelessWidget {
  const CommonImage(this.path,
      {super.key,
        this.color,
        this.width,
        this.height,
        this.errorWidget,
        this.fit = BoxFit.contain,
        this.radius = 2,
        this.disablePreview = false});

  final String path;
  final Color? color;
  final double? width;
  final double? height;
  final Widget? errorWidget;
  final BoxFit fit;
  final double radius;
  final bool disablePreview;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Builder(
          builder: (context) {
            if (path.startsWith('http') || path.startsWith('Assets/')) {
              return _buildCacheImage(context);
            } else if (path.endsWith('.svg')) {
              return SvgPicture.asset(
                path,
                // ignore: deprecated_member_use
                color: color,
                width: width,
                height: height,
                fit: fit,
              );
            } else if (path.endsWith('.png') ||
                path.endsWith('.jpeg') ||
                path.endsWith('.gif') ||
                path.endsWith('.jpg')) {
              return Image.asset(
                path,
                color: color,
                width: width,
                height: height,
                fit: fit,
              );
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
  Widget _buildCacheImage(BuildContext context) {
    // if (path.toLowerCase().endsWith('.pdf')) {
    //   return _pdfThumbNail();
    // }

    bool isInsImage = path.contains('Assets/');
    // String url = isInsImage ? "${NetworkEndpoints.uploadImageBaseUrl}/$path" : path;

    return InkWell(
     /* onTap: () {
        if (!disablePreview) {
          showImagePreview(context, url);
        }
      },*/
      child: CachedNetworkImage(
        imageUrl: 'url',
        color: color,
        width: width,
        height: height,
        fit: fit,
        errorWidget: (context, url, error) {
          return errorWidget ?? const Icon(Icons.error);
        },
        progressIndicatorBuilder: (context, url, progress) {
          return SizedBox(
            height: 50,
            width: 50,
            child: SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(
                color: AppColors.weighTrackOrange,
                value: progress.progress,
                strokeWidth: 2,
              ),
            ),
          );
        },
      ),
    );
  }
}