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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;


  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Login validation
  void _login() {
   /* if (_formKey.currentState!.validate()) {
      // Connect AuthBloc here.
      //
      // context.read<AuthBloc>().add(
      //   LoginRequested(
      //     email: _emailController.text.trim(),
      //     password: _passwordController.text,
      //   ),
      // );

      context.pushReplacementNamed('dashboard');
    }*/

    context.pushReplacementNamed('dashboard');

  }

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      headerHeight: MediaQuery.sizeOf(context).height * 0.44,
      showHeader: true,
      showDecorativeCircles: true,
      headerContent: _buildHeader(),
      body: Column(
        children: [
          _buildLoginCard(),
        ],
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

  // Login card
  Widget _buildLoginCard() {
    return CommonContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 30,
      ),
      decoration: BoxDecoration(
        color: AppColors.weighTrackWhite,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: AppColors.weighTrackLightGrey,
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.weighTrackGradient2.withOpacity(0.09),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card heading
            Center(
              child: CommonText(
                text: 'Login to Your Account',
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColors.weighTrackGradient1,
              ),
            ),

            9.SH,

            Center(
              child: CommonText(
                text: 'Enter your credentials to continue',
                fontSize: 13,
                color: AppColors.weighTrackGrey,
              ),
            ),

            30.SH,

            // Username
            _buildLabel('Username'),

            _buildEmailField(),

            22.SH,

            // Password
            _buildLabel('Password'),

            _buildPasswordField(),

            8.SH,

            // Forgot password
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  // Navigate to forgot password screen
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 35),
                  tapTargetSize:
                  MaterialTapTargetSize.shrinkWrap,
                ),
                child: CommonText(
                  text: 'Forgot Password?',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.weighTrackGradient2,
                ),
              ),
            ),

            25.SH,

            // Login button
            _buildLoginButton(),

            25.SH,

            // Divider
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: AppColors.weighTrackGrey.withOpacity(0.5),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12,
                  ),
                  child: CommonText(
                    text: 'SECURE LOGIN',
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.weighTrackGrey.withOpacity(0.7),
                  ),
                ),

                Expanded(
                  child: Divider(
                    color: AppColors.weighTrackGrey.withOpacity(0.5),
                  ),
                ),
              ],
            ),

            18.SH,

            // Security information
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  color: AppColors.weighTrackDarkGreenColor,
                  size: 19,
                ),

                8.SW,

                Flexible(
                  child: CommonText(
                    text: 'Your information is protected',
                    fontSize: 12,
                    color: AppColors.weighTrackGrey.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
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

  // Username field
  Widget _buildEmailField() {
    return CommonTextFiled(
      textController: _emailController,
      hintText: 'Enter your username',
      textInputType: TextInputType.text,
      inputFormatters: [RegXDetails.emailValidation],
      prefixIcon: Icon(
        Icons.person_outline_rounded,
        color: AppColors.weighTrackIcon,
        size: 21,
      ),

      filledColor: AppColors.weighTrackInputColor,
      borderColor: AppColors.weighTrackBorder,
      borderWidth: 1,
      isBorder: true,
      borderRadius: BorderRadius.circular(13),

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),

      validation: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter your username';
        }

        if (!RegExp(
          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
        ).hasMatch(value.trim())) {
          return 'Please enter a valid email address';
        }

        return null;
      },
    );
  }

  // Password field
  Widget _buildPasswordField() {
    return CommonTextFiled(
      textController: _passwordController,
      hintText: 'Enter your password',
      obscureText: _obscurePassword,
      textInputType: TextInputType.visiblePassword,

      prefixIcon: Icon(
        Icons.lock_outline_rounded,
        color: AppColors.weighTrackIcon,
        size: 21,
      ),

      suffixIcon: IconButton(
        onPressed: () {
          setState(() {
            _obscurePassword = !_obscurePassword;
          });
        },
        icon: Icon(
          _obscurePassword
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: AppColors.weighTrackEye,
          size: 21,
        ),
      ),

      filledColor: AppColors.weighTrackInputColor,
      borderColor: AppColors.weighTrackBorder,
      borderWidth: 1,
      isBorder: true,
      borderRadius: BorderRadius.circular(13),

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),

      validation: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your password';
        }

        if (value.length < 6) {
          return 'Password must contain at least 6 characters';
        }

        return null;
      },
    );
  }

  // Login button
  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: _login,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.weighTrackGradient2,
          foregroundColor: AppColors.weighTrackWhite,
          elevation: 2,
          shadowColor: AppColors.weighTrackGradient2.withOpacity(0.25),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonText(
              text: 'LOGIN',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.weighTrackWhite,
            ),

            SizedBox(width: 12),

            Icon(
              Icons.arrow_forward_rounded,
              color: AppColors.weighTrackWhite,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

}
