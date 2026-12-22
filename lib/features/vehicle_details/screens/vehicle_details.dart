/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nmdc/core/widgets/common_container.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/regex_details.dart';
import '../../../core/utils/utility.dart';
import '../../../core/widgets/common_scaffold.dart';
import '../../../core/widgets/common_text.dart';
import '../../../core/widgets/common_textfield.dart';

class VehicleDetails extends StatefulWidget {
  final String vehicleNumber;

  const VehicleDetails({super.key, required this.vehicleNumber});

  @override
  State<VehicleDetails> createState() => _VehicleDetailsState();
}

class _VehicleDetailsState extends State<VehicleDetails> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      headerHeight: MediaQuery.sizeOf(context).height * 0.44,
      showHeader: true,
      showDecorativeCircles: true,
      headerContent: _buildHeader(),
      body: Column(
        children: [],
      ),
    );
  }

  // Header section
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        15.SH,

        Row(
          children: [
            CommonContainer(
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                color: AppColors.weighTrackWhite.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.weighTrackWhite.withOpacity(0.3),
                  width: 1.2,
                ),
              ),
              child: const Icon(
                Icons.business_rounded,
                color: AppColors.weighTrackWhite,
                size: 35,
              ),
            ),

            15.SW,

            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: 'NMDC',
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.weighTrackWhite,
                  ),
                ],
              ),
            ),
          ],
        ),

        30.SH,

        const CommonText(
          text: 'Welcome Back!',
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: AppColors.weighTrackWhite,
        ),

        8.SH,

        const CommonText(
          text: 'Sign in to access your workspace',
          fontSize: 15,
          color: AppColors.weighTrackWhite,
        ),

        15.SH,
      ],
    );
  }

  // Field label
  Widget _buildLabel(String label) {
    return CommonText(
      text: label,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: AppColors.weighTrackGradient1,
    );
  }

}
