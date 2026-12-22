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
import 'package:nmdc/core/widgets/common_card.dart';
import 'package:nmdc/core/widgets/common_text.dart';
import 'package:nmdc/core/widgets/common_header_title.dart';
import 'package:nmdc/core/widgets/common_textfield.dart';

import '../../../core/utils/utility.dart';
import '../../../core/widgets/common_scaffold.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final TextEditingController _searchController =
  TextEditingController();

  static const Color navy = Color(0xFF173D68);
  static const Color blue = Color(0xFF2D9BC0);
  static const Color background = Color(0xFFF5F6F8);
  static const Color textColor = Color(0xFF263746);
  static const Color greyColor = Color(0xFF84919B);

  get vehicleNumber => null;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: 2,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  // Search vehicle and navigate to details screen.
  void _searchVehicle() {
    final vehicleNumber = _searchController.text.trim();

   /* if (vehicleNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter vehicle number'),
        ),
      );
      return;
    }*/

    context.push(
      '/vehicle-details',
      extra: vehicleNumber.toUpperCase(),
    );
  }

  @override
  Widget build(BuildContext context) {
    /*return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildDashboardContent(isExternal: true),
                  _buildDashboardContent(isExternal: false),
                ],
              ),
            ),
          ],
        ),
      ),
    );*/
    return CommonScaffold(
      headerHeight: MediaQuery.sizeOf(context).height * 0.25,
      showHeader: true,
      scrollable: false,
      padding: EdgeInsets.zero,
      body: Column(
        children: [
          _buildHeader(),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildDashboardContent(isExternal: true),
                _buildDashboardContent(isExternal: false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // HEADER
  // ------------------------------------------------

  Widget _buildHeader() {
    return CommonContainer(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
       /* gradient: LinearGradient(
          colors: [
            Color(0xFF102F55),
            Color(0xFF1B4A7C),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),*/
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // App title
          Row(
            children: [
              CommonContainer(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(9),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.local_shipping_rounded,
                  color: navy,
                  size: 23,
                ),
              ),

             10.SW,

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'NMDC Vehicle Management',
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Vehicle search field
          14.SH,
          _buildSearchField(),

          14.SH,

          // External / Internal tabs
          _buildMovementTabs(),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // VEHICLE SEARCH FIELD
  // ------------------------------------------------

  Widget _buildSearchField() {
    return CommonTextFiled(
      titleName: '',
      textController: _searchController,
      hintText: 'Search vehicle number...',
      textInputType: TextInputType.text,
      textFontSize: 13,
      textColor: textColor,
      filledColor: Colors.white,
      borderRadius: BorderRadius.circular(9),
      isBorder: false,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      prefixIcon: const Icon(
        Icons.search_rounded,
        color: Color(0xFF52768A),
        size: 21,
      ),
      suffixIcon: IconButton(
        onPressed: _searchVehicle,
        icon: const Icon(
          Icons.arrow_forward_rounded,
          color: blue,
        ),
      ),
      onFieldSubmitted: (_) => _searchVehicle(),
    );
  }

  // ------------------------------------------------
  // MOVEMENT TABS
  // ------------------------------------------------

  Widget _buildMovementTabs() {
    return CommonContainer(
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(9),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        labelColor: navy,
        unselectedLabelColor: Colors.white,
        labelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          fontFamily: 'Gilroy',
        ),
        dividerColor: Colors.transparent,
        tabs: const [
          Tab(text: 'External'),
          Tab(text: 'Internal'),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // DASHBOARD CONTENT
  // ------------------------------------------------

  Widget _buildDashboardContent({
    required bool isExternal,
  }) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section heading
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonHeaderTitle(
                title: isExternal
                    ? 'External Movement'
                    : 'Internal Movement',
                fontSize: 15,
                color: textColor,
                fontWeight: FontWeight.w600,
              ),

              // _buildLiveBadge(),
            ],
          ),

          12.SH,

          // Summary cards
          _buildSummaryCards(isExternal),

          18.SH,

          /*// Movement status
          const CommonHeaderTitle(
            title: 'Vehicle movement status',
            fontSize: 15,
            color: textColor,
            fontWeight: FontWeight.w600,
          ),

          10.SH,

          _buildMovementStatus(isExternal),*/

          18.SH,

          // Recent transactions
          const CommonHeaderTitle(
            title: 'Recent vehicle transactions',
            fontSize: 15,
            color: textColor,
            fontWeight: FontWeight.w600,
          ),

          10.SH,

          _buildRecentTransactions(isExternal),

        ],
      ),
    );
  }

  // ------------------------------------------------
  // LIVE BADGE
  // ------------------------------------------------

  Widget _buildLiveBadge() {
    return CommonContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F5EC),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const CommonText(
        text: 'Live overview',
        color: Color(0xFF24865C),
        fontSize: 10,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // ------------------------------------------------
  // SUMMARY CARDS
  // ------------------------------------------------

  Widget _buildSummaryCards(bool isExternal) {
    final cards = isExternal
        ? [
      _SummaryData(
        title: 'Total vehicles today',
        value: '128',
        icon: Icons.local_shipping_outlined,
        color: blue,
      ),
      _SummaryData(
        title: 'Vehicles in yard',
        value: '36',
        icon: Icons.inventory_2_outlined,
        color: const Color(0xFF4384C5),
      ),
      _SummaryData(
        title: 'Pending weighment',
        value: '12',
        icon: Icons.scale_outlined,
        color: const Color(0xFFD69B35),
      ),
      _SummaryData(
        title: 'Invoice pending',
        value: '5',
        icon: Icons.receipt_long_outlined,
        color: const Color(0xFFD69B35),
      ),
    ]
        : [
      _SummaryData(
        title: 'Total vehicles today',
        value: '84',
        icon: Icons.local_shipping_outlined,
        color: blue,
      ),
      _SummaryData(
        title: 'Vehicles in yard',
        value: '20',
        icon: Icons.inventory_2_outlined,
        color: const Color(0xFF4384C5),
      ),
      _SummaryData(
        title: 'Pending weighment',
        value: '7',
        icon: Icons.scale_outlined,
        color: const Color(0xFFD69B35),
      ),
      _SummaryData(
        title: 'Invoice pending',
        value: '2',
        icon: Icons.receipt_long_outlined,
        color: const Color(0xFFD69B35),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cards.length,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.8,
      ),
      itemBuilder: (context, index) {
        final item = cards[index];

        return CommonCard(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFFE1E6EA),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                item.icon,
                color: item.color,
                size: 21,
              ),

              5.SH,

              CommonText(
                text: item.value,
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),

              CommonText(
                text: item.title,
                color: greyColor,
                fontSize: 10,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }

  // ------------------------------------------------
  // VEHICLE MOVEMENT STATUS
  // ------------------------------------------------

  Widget _buildMovementStatus(bool isExternal) {
    final statuses = [
      _MovementData(
        title: 'Entry completed',
        percentage: 100,
        color: const Color(0xFF26966B),
      ),
      _MovementData(
        title: 'Tare completed',
        percentage: isExternal ? 78 : 72,
        color: const Color(0xFF4384C5),
      ),
      _MovementData(
        title: 'Gross completed',
        percentage: isExternal ? 62 : 55,
        color: const Color(0xFFD69B35),
      ),
      _MovementData(
        title: 'Invoice generated',
        percentage: isExternal ? 48 : 40,
        color: const Color(0xFF26966B),
      ),
    ];

    return CommonCard(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE1E6EA),
        ),
      ),
      child: Column(
        children: statuses.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 13),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: item.title,
                      color: textColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),

                    CommonText(
                      text: '${item.percentage}%',
                      color: greyColor,
                      fontSize: 10,
                    ),
                  ],
                ),

                7.SH,

                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: item.percentage / 100,
                    minHeight: 5,
                    backgroundColor:
                    const Color(0xFFE9ECEF),
                    valueColor:
                    AlwaysStoppedAnimation(item.color),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ------------------------------------------------
  // RECENT TRANSACTIONS
  // ------------------------------------------------

  Widget _buildRecentTransactions(bool isExternal) {
    final transactions = isExternal
        ? [
      _TransactionData(
        vehicleNumber: 'OD 05 AB 1234',
        stage: 'Tare completed',
        status: 'Completed',
        backgroundColor: const Color(0xFFE0F3E9),
        textColor: const Color(0xFF27875E),
      ),
      _TransactionData(
        vehicleNumber: 'OD 05 CD 5678',
        stage: 'Gross weighment',
        status: 'In progress',
        backgroundColor: const Color(0xFFFFE9DF),
        textColor: const Color(0xFFB76C43),
      ),
      _TransactionData(
        vehicleNumber: 'OD 05 EF 9012',
        stage: 'Invoice status',
        status: 'Pending',
        backgroundColor: const Color(0xFFFFE5E8),
        textColor: const Color(0xFFD15D70),
      ),
    ]
        : [
      _TransactionData(
        vehicleNumber: 'OD 05 GH 3456',
        stage: 'Tare completed',
        status: 'Completed',
        backgroundColor: const Color(0xFFE0F3E9),
        textColor: const Color(0xFF27875E),
      ),
      _TransactionData(
        vehicleNumber: 'OD 05 IJ 7890',
        stage: 'Gross weighment',
        status: 'In progress',
        backgroundColor: const Color(0xFFFFE9DF),
        textColor: const Color(0xFFB76C43),
      ),
      _TransactionData(
        vehicleNumber: 'OD 05 KL 1234',
        stage: 'Invoice status',
        status: 'Pending',
        backgroundColor: const Color(0xFFFFE5E8),
        textColor: const Color(0xFFD15D70),
      ),
    ];

    return CommonCard(
      padding: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE1E6EA),
        ),
      ),
      child: Column(
        children: transactions.map((item) {
          return InkWell(
            onTap: () {
              context.push(
                '/vehicle-details',
                extra: item.vehicleNumber,
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 13,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: item.vehicleNumber,
                          color: textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),

                        4.SH,

                        CommonText(
                          text: item.stage,
                          color: greyColor,
                          fontSize: 10,
                        ),
                      ],
                    ),
                  ),

                  CommonContainer(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: item.backgroundColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: CommonText(
                      text: item.status,
                      color: item.textColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ------------------------------------------------
// DATA MODELS
// ------------------------------------------------

class _SummaryData {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryData({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class _MovementData {
  final String title;
  final int percentage;
  final Color color;

  const _MovementData({
    required this.title,
    required this.percentage,
    required this.color,
  });
}

class _TransactionData {
  final String vehicleNumber;
  final String stage;
  final String status;
  final Color backgroundColor;
  final Color textColor;

  const _TransactionData({
    required this.vehicleNumber,
    required this.stage,
    required this.status,
    required this.backgroundColor,
    required this.textColor,
  });
}
