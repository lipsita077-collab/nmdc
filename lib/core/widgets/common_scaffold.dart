/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */


import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class CommonScaffold extends StatelessWidget {
  final Widget body;
  final double? headerHeight;
  final bool showHeader;
  final bool showDecorativeCircles;
  final Color? backgroundColor;
  final Widget? headerContent;
  final EdgeInsetsGeometry padding;
  final bool scrollable;

  const CommonScaffold({
    super.key,
    required this.body,
    this.headerHeight,
    this.showHeader = true,
    this.showDecorativeCircles = true,
    this.backgroundColor,
    this.headerContent,
    this.padding = const EdgeInsets.symmetric(
      horizontal: 22,
      vertical: 20,
    ),
    this.scrollable = true,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor:
      backgroundColor ?? AppColors.weighTrackBg,
      body: Stack(
        children: [
          // Gradient background header
          if (showHeader)
            _buildGradientHeader(screenHeight),

          // Main page content
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 520,
                ),
                child: Padding(
                  padding: padding,
                  child: scrollable
                      ? _buildScrollableBody()
                      : _buildFixedBody(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Modern gradient header
  Widget _buildGradientHeader(double screenHeight) {
    return Container(
      height: headerHeight ?? screenHeight * 0.36,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.weighTrackGradient1,
            AppColors.weighTrackGradient2,
            AppColors.weighTrackGradient3,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(38),
          bottomRight: Radius.circular(38),
        ),
      ),
      child: showDecorativeCircles
          ? Stack(
        clipBehavior: .hardEdge,
        children: [
          Positioned(
            top: -75,
            right: -45,
            child: _buildCircle(190),
          ),
          Positioned(
            top: 130,
            left: -75,
            child: _buildCircle(155),
          ),
          Positioned(
            bottom: -85,
            right: 60,
            child: _buildCircle(130),
          ),
        ],
      )
          : null,
    );
  }

  // Scrollable body
  Widget _buildScrollableBody() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (headerContent != null) ...[
            headerContent!,
            const SizedBox(height: 20),
          ],
          body,
        ],
      ),
    );
  }

  // Fixed body - supports Expanded and TabBarView
  Widget _buildFixedBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (headerContent != null) ...[
          headerContent!,
          const SizedBox(height: 12),
        ],
        Expanded(
          child: body,
        ),
      ],
    );
  }

  // Decorative circles
  Widget _buildCircle(double size) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.07),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
          width: 1,
        ),
      ),
    );
  }
}

