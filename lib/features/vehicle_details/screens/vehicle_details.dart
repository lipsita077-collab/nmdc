/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 *//*


import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nmdc/core/constants/app_colors.dart';
import 'package:nmdc/core/widgets/common_card.dart';
import 'package:nmdc/core/widgets/common_header_title.dart';
import 'package:nmdc/core/widgets/common_scaffold.dart';
import 'package:nmdc/core/widgets/common_textfield.dart';

import '../../../core/utils/utility.dart';
import '../../../core/widgets/common_container.dart';
import '../../../core/widgets/common_text.dart';

class VehicleDetails extends StatefulWidget {
  final String vehicleNumber;
  const VehicleDetails({super.key, required this.vehicleNumber});

  @override
  State<VehicleDetails> createState() =>
      _VehicleDetailsState();
}

class _VehicleDetailsState extends State<VehicleDetails> {
  final TextEditingController _searchController =
  TextEditingController();

  Map<String, dynamic>? vehicleData;
  bool isSearched = false;

  // Sample data. Replace with your API response.
  final Map<String, Map<String, dynamic>> vehicleList = {
    'OD02AB1234': {
      'vehicleNumber': 'OD02AB1234',
      'tag_id': 'AN67689678687',
      'driverName': 'Rajesh Kumar',
      'entry_time': '20-12-2026 11:34',
      'tare_weight': '12321',
      'gross_weight': '4545555',
      'exit_time': '20-12-2026 04:56',
    },
    'OD05CD5678': {
      'vehicleNumber': 'OD05CD5678',
      'tag_id': 'AS67687678989',
      'driverName': 'Amit Das',
      'entry_time': '20-12-2026 02:51',
      'tare_weight': '46421',
      'gross_weight': '4335555',
      'exit_time': '20-12-2026 04:58',
    },
  };

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchVehicle() {
    final vehicleNumber =
    _searchController.text.trim().toUpperCase();

    if (vehicleNumber.isEmpty) {
      setState(() {
        vehicleData = null;
        isSearched = false;
      });
      return;
    }

    setState(() {
      vehicleData = vehicleList[vehicleNumber];
      isSearched = true;
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      vehicleData = null;
      isSearched = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      headerHeight: 190,
      showHeader: true,
      showDecorativeCircles: true,
      scrollable: false,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          _buildHeader(),
          _buildBody(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        15.SH,
        Row(
          children: [
            InkWell(
              onTap: () => context.pop(),
              child: const Icon(
                Icons.arrow_back,
                size: 21,
              ),
            ),

            10.SW,

            const CommonHeaderTitle(
              title: 'Vehicle Search',
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: Color(0xFF263F46),
            ),
          ],
        ),

        7.SH,

        const CommonHeaderTitle(
          title: 'Search vehicle details using registration number',
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Color(0xFF536B6C),
        ),

        15.SH,

      ],
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSearchSection(),
        10.SH,
        if (vehicleData != null)
          _buildVehicleDetails()
        else if (isSearched)
          _buildEmptyResult()
        else
          _buildInitialView(),
      ],
    );
  }

  Widget _buildSearchSection() {
    return CommonCard(
      borderRadius: 16,
      elevation: 3,
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CommonHeaderTitle(
            title: 'Search Vehicle',
            fontSize: 16,
            color: Color(0xFF344B49),
          ),

          12.SH,

          CommonTextFiled(
            titleName: '',
            textController: _searchController,
            hintText: 'Enter vehicle number',
            textInputType: TextInputType.text,
            textFontSize: 14,
            fontWeight: FontWeight.w500,
            textCapitalization: TextCapitalization.characters,
            readOnly: false,
            textColor: const Color(0xFF344B49),
            filledColor: const Color(0xFFF5F8F6),
            borderRadius: BorderRadius.circular(12),
            isBorder: true,
            borderColor: const Color(0xFFDCE7E1),
            focusedBorderColor: const Color(0xFF547C78),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
            prefixIcon: const Icon(
              Icons.directions_car_outlined,
              color: Color(0xFF547C78),
              size: 21,
            ),
            suffixIcon: IconButton(
              onPressed: () {
                if (_searchController.text.trim().isNotEmpty) {
                  _clearSearch();
                } else {
                  _searchVehicle();
                }
              },
              icon: Icon(
                _searchController.text.trim().isNotEmpty
                    ? Icons.close_rounded
                    : Icons.search_rounded,
                color: const Color(0xFF547C78),
                size: 24,
              ),
            ),
            onChanged: (_) {
              setState(() {});
            },
            onFieldSubmitted: (_) => _searchVehicle(),
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleDetails() {
    final data = vehicleData!;
    final isActive = data['status'] == 'Active';

    return CommonCard(
      borderRadius: 18,
      elevation: 3,
      padding: const EdgeInsets.all(17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CommonCard(
                borderRadius: 12,
                // color: const Color(0xFFE8F0EC),
                padding: const EdgeInsets.all(10),
                child: const Icon(
                  Icons.local_shipping_outlined,
                  color: Color(0xFF547C78),
                  size: 25,
                ),
              ),

              12.SW,

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'Vehicle Number',
                        fontSize: 12,
                        color: Colors.grey,
                    ),
                    4.SH,
                    CommonText(
                      text: data['vehicleNumber'],
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF344B49),
                    ),
                  ],
                ),
              ),
              // _buildStatusBadge(isActive),
            ],
          ),
          const Divider(
            height: 28,
            color: Color(0xFFE9EFEB),
          ),
          _buildDetailRow(
            icon: Icons.person_outline,
            title: 'Driver Name',
            value: data['driverName'],
          ),
          _buildDetailRow(
            icon: Icons.directions_car_outlined,
            title: 'Tag Id',
            value: data['tag_id'],
          ),
          _buildDetailRow(
            icon: Icons.login_rounded,
            title: 'Entry Time',
            value: data['entry_time'],
          ),
          _buildDetailRow(
            icon: Icons.scale_outlined,
            title: 'Tare Weight',
            value: data['tare_weight'],
          ),
          _buildDetailRow(
            icon: Icons.monitor_weight_outlined,
            title: 'Gross Weight',
            value: data['gross_weight'],
          ),
          _buildDetailRow(
            icon: Icons.logout_rounded,
            title: 'Exit Time',
            value: data['exit_time'],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(bool isActive) {
    final statusColor =
    isActive ? const Color(0xFF438765) : Colors.redAccent;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: CommonText(
        text: isActive ? 'Active' : 'Inactive',
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: statusColor,
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        children: [
          Icon(
            icon,
            size: 19,
            color: const Color(0xFF779B96),
          ),
          10.SW,
          Expanded(
            child: CommonText(
              text: title,
                fontSize: 13,
                color: Color(0xFF82918D),
            ),
          ),
          Flexible(
            child: CommonText(
              text: value,
              textAlign: TextAlign.end,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF344B49),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyResult() {
    return _buildMessageCard(
      icon: Icons.search_off_rounded,
      title: 'No Vehicle Found',
      subtitle: 'Please check the vehicle number and try again.',
    );
  }

  Widget _buildInitialView() {
    return _buildMessageCard(
      icon: Icons.manage_search_rounded,
      title: 'Search Vehicle Details',
      subtitle: 'Enter a registration number to view vehicle information.',
    );
  }

  Widget _buildMessageCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return CommonCard(
      borderRadius: 18,
      elevation: 1,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 30,
      ),
      child: Center(
        child: Column(
          children: [
            Icon(
              icon,
              size: 42,
              color: const Color(0xFF91ADA2),
            ),
            12.SH,
            CommonText(
              text: title,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF344B49),
            ),
            6.SH,
            CommonText(
              text: subtitle,
              textAlign: TextAlign.center,
                fontSize: 12,
                color: Color(0xFF82918D),
            ),
          ],
        ),
      ),
    );
  }
}
*/


/*
 * Created by Lipsita Priyadarshinee
 * Copyright (c) 2026 All rights reserved.
 */

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nmdc/core/constants/app_colors.dart';
import 'package:nmdc/core/widgets/common_card.dart';
import 'package:nmdc/core/widgets/common_header_title.dart';
import 'package:nmdc/core/widgets/common_scaffold.dart';
import 'package:nmdc/core/widgets/common_textfield.dart';

import '../../../core/utils/utility.dart';
import '../../../core/widgets/common_container.dart';
import '../../../core/widgets/common_text.dart';

class VehicleDetails extends StatefulWidget {
  final String vehicleNumber;

  const VehicleDetails({
    super.key,
    required this.vehicleNumber,
  });

  @override
  State<VehicleDetails> createState() => _VehicleDetailsState();
}

class _VehicleDetailsState extends State<VehicleDetails> {
  final TextEditingController _searchController =
  TextEditingController();

  Map<String, dynamic>? vehicleData;
  bool isSearched = false;

  static const Color textColor = Color(0xFF344B49);
  static const Color greyColor = Color(0xFF82918D);
  static const Color primaryColor = Color(0xFF547C78);
  static const Color borderColor = Color(0xFFDCE7E1);

  // Sample vehicle data. Replace with your API response.
  final Map<String, Map<String, dynamic>> vehicleList = {
    'OD02AB1234': {
      'vehicleNumber': 'OD02AB1234',
      'tag_id': 'AN67689678687',
      'driverName': 'Rajesh Kumar',
      'entry_time': '20-12-2026 11:34',
      'tare_weight': '12321',
      'gross_weight': '4545555',
      'exit_time': '20-12-2026 04:56',
    },
    'OD05CD5678': {
      'vehicleNumber': 'OD05CD5678',
      'tag_id': 'AS67687678989',
      'driverName': 'Amit Das',
      'entry_time': '20-12-2026 02:51',
      'tare_weight': '46421',
      'gross_weight': '4335555',
      'exit_time': '20-12-2026 04:58',
    },
  };

  // Sample previous weighment history.
  // Replace this with the history list received from your API.
  final Map<String, List<Map<String, dynamic>>> previousHistory = {
    'OD02AB1234': [
      {
        'date': '18-12-2026',
        'transactionNo': 'WM-00125',
        'tareWeight': '12,500 kg',
        'grossWeight': '35,800 kg',
        'netWeight': '23,300 kg',
        'material': 'Iron Ore',
        'entryTime': '09:15 AM',
        'exitTime': '11:40 AM',
        'status': 'Completed',
      },
      {
        'date': '15-12-2026',
        'transactionNo': 'WM-00108',
        'tareWeight': '12,400 kg',
        'grossWeight': '34,900 kg',
        'netWeight': '22,500 kg',
        'material': 'Coal',
        'entryTime': '10:20 AM',
        'exitTime': '12:15 PM',
        'status': 'Completed',
      },
      {
        'date': '12-12-2026',
        'transactionNo': 'WM-00092',
        'tareWeight': '12,600 kg',
        'grossWeight': '36,200 kg',
        'netWeight': '23,600 kg',
        'material': 'Iron Ore',
        'entryTime': '08:45 AM',
        'exitTime': '10:55 AM',
        'status': 'Completed',
      },
    ],
    'OD05CD5678': [
      {
        'date': '17-12-2026',
        'transactionNo': 'WM-00119',
        'tareWeight': '13,100 kg',
        'grossWeight': '39,200 kg',
        'netWeight': '26,100 kg',
        'material': 'Iron Ore',
        'entryTime': '09:30 AM',
        'exitTime': '12:10 PM',
        'status': 'Completed',
      },
      {
        'date': '14-12-2026',
        'transactionNo': 'WM-00102',
        'tareWeight': '12,900 kg',
        'grossWeight': '37,800 kg',
        'netWeight': '24,900 kg',
        'material': 'Coal',
        'entryTime': '11:00 AM',
        'exitTime': '01:20 PM',
        'status': 'Completed',
      },
    ],
  };

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchVehicle() {
    final vehicleNumber =
    _searchController.text.trim().toUpperCase();

    if (vehicleNumber.isEmpty) {
      setState(() {
        vehicleData = null;
        isSearched = false;
      });
      return;
    }

    setState(() {
      vehicleData = vehicleList[vehicleNumber];
      isSearched = true;
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      vehicleData = null;
      isSearched = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      headerHeight: 190,
      showHeader: true,
      showDecorativeCircles: true,
      scrollable: false,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 20),
              child: _buildBody(),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        15.SH,
        Row(
          children: [
            InkWell(
              onTap: () => context.pop(),
              child: const Icon(
                Icons.arrow_back,
                size: 21,
              ),
            ),
            10.SW,
            const CommonHeaderTitle(
              title: 'Vehicle Search',
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: Color(0xFF263F46),
            ),
          ],
        ),
        7.SH,
        const CommonHeaderTitle(
          title: 'Search vehicle details using registration number',
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Color(0xFF536B6C),
        ),
        15.SH,
      ],
    );
  }

  // ------------------------------------------------
  // BODY
  // ------------------------------------------------

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSearchSection(),
        10.SH,
        if (vehicleData != null) ...[
          _buildVehicleDetails(),
          16.SH,
          _buildPreviousHistory(),
        ] else if (isSearched)
          _buildEmptyResult()
        else
          _buildInitialView(),
      ],
    );
  }

  // ------------------------------------------------
  // SEARCH SECTION
  // ------------------------------------------------

  Widget _buildSearchSection() {
    return CommonCard(
      borderRadius: 16,
      elevation: 3,
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CommonHeaderTitle(
            title: 'Search Vehicle',
            fontSize: 16,
            color: Color(0xFF344B49),
          ),
          12.SH,
          CommonTextFiled(
            titleName: '',
            textController: _searchController,
            hintText: 'Enter vehicle number',
            textInputType: TextInputType.text,
            textFontSize: 14,
            fontWeight: FontWeight.w500,
            textCapitalization: TextCapitalization.characters,
            readOnly: false,
            textColor: const Color(0xFF344B49),
            filledColor: const Color(0xFFF5F8F6),
            borderRadius: BorderRadius.circular(12),
            isBorder: true,
            borderColor: const Color(0xFFDCE7E1),
            focusedBorderColor: const Color(0xFF547C78),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
            prefixIcon: const Icon(
              Icons.directions_car_outlined,
              color: Color(0xFF547C78),
              size: 21,
            ),
            suffixIcon: IconButton(
              onPressed: () {
                if (_searchController.text.trim().isNotEmpty) {
                  _clearSearch();
                } else {
                  _searchVehicle();
                }
              },
              icon: Icon(
                _searchController.text.trim().isNotEmpty
                    ? Icons.close_rounded
                    : Icons.search_rounded,
                color: const Color(0xFF547C78),
                size: 24,
              ),
            ),
            onChanged: (_) {
              setState(() {});
            },
            onFieldSubmitted: (_) => _searchVehicle(),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // CURRENT VEHICLE DETAILS
  // ------------------------------------------------

  Widget _buildVehicleDetails() {
    final data = vehicleData!;

    return CommonCard(
      borderRadius: 18,
      elevation: 3,
      padding: const EdgeInsets.all(17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CommonCard(
                borderRadius: 12,
                padding: const EdgeInsets.all(10),
                child: const Icon(
                  Icons.local_shipping_outlined,
                  color: Color(0xFF547C78),
                  size: 25,
                ),
              ),
              12.SW,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CommonText(
                      text: 'Vehicle Number',
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                    4.SH,
                    CommonText(
                      text: data['vehicleNumber'] ?? '-',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF344B49),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(
            height: 28,
            color: Color(0xFFE9EFEB),
          ),
          _buildDetailRow(
            icon: Icons.person_outline,
            title: 'Driver Name',
            value: data['driverName'] ?? '-',
          ),
          _buildDetailRow(
            icon: Icons.directions_car_outlined,
            title: 'Tag Id',
            value: data['tag_id'] ?? '-',
          ),
          _buildDetailRow(
            icon: Icons.login_rounded,
            title: 'Entry Time',
            value: data['entry_time'] ?? '-',
          ),
          _buildDetailRow(
            icon: Icons.scale_outlined,
            title: 'Tare Weight',
            value: data['tare_weight'] ?? '-',
          ),
          _buildDetailRow(
            icon: Icons.monitor_weight_outlined,
            title: 'Gross Weight',
            value: data['gross_weight'] ?? '-',
          ),
          _buildDetailRow(
            icon: Icons.logout_rounded,
            title: 'Exit Time',
            value: data['exit_time'] ?? '-',
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // PREVIOUS DATE HISTORY
  // ------------------------------------------------

  Widget _buildPreviousHistory() {
    final vehicleNumber =
        vehicleData?['vehicleNumber']?.toString() ?? '';

    final history = previousHistory[vehicleNumber] ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const CommonHeaderTitle(
              title: 'Previous Date History',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF344B49),
            ),
            CommonContainer(
              padding: const EdgeInsets.symmetric(
                horizontal: 9,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0EC),
                borderRadius: BorderRadius.circular(20),
              ),
              child: CommonText(
                text: '${history.length} Records',
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: primaryColor,
              ),
            ),
          ],
        ),
        12.SH,

        if (history.isEmpty)
          _buildNoHistory()
        else
          ...history.map(
                (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildHistoryCard(item),
            ),
          ),
      ],
    );
  }

  Widget _buildHistoryCard(Map<String, dynamic> item) {
    return CommonCard(
      borderRadius: 16,
      elevation: 2,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date and status
          Row(
            children: [
              const Icon(
                Icons.calendar_month_outlined,
                color: primaryColor,
                size: 18,
              ),

              7.SW,

              Expanded(
                child: CommonText(
                  text: item['date'] ?? '-',
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),

              _buildHistoryStatus(item['status'] ?? 'Completed'),

            ],
          ),

          10.SH,

          const Divider(
            height: 1,
            color: Color(0xFFE9EFEB),
          ),

          12.SH,

          // Transaction number
          _buildHistoryRow(
            icon: Icons.receipt_long_outlined,
            title: 'Transaction No.',
            value: item['transactionNo'] ?? '-',
          ),

          12.SH,

          // Weight details
          _buildWeightSummary(item),

          12.SH,
          const Divider(
            height: 1,
            color: Color(0xFFE9EFEB),
          ),
          /*12.SH,

          _buildHistoryRow(
            icon: Icons.inventory_2_outlined,
            title: 'Material',
            value: item['material'] ?? '-',
          ),*/

          12.SH,

          // Entry and exit time
          Row(
            children: [
              Expanded(
                child: _buildHistoryTime(
                  title: 'Entry Time',
                  value: item['entryTime'] ?? '-',
                  icon: Icons.login_rounded,
                  color: const Color(0xFF27875E),
                ),
              ),

              8.SW,

              Expanded(
                child: _buildHistoryTime(
                  title: 'Exit Time',
                  value: item['exitTime'] ?? '-',
                  icon: Icons.logout_rounded,
                  color: const Color(0xFFD15D70),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // WEIGHT SUMMARY
  // ------------------------------------------------

  Widget _buildWeightSummary(Map<String, dynamic> item) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F8F6),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: const Color(0xFFE5EDE8),
        ),
      ),
      child: Column(
        children: [
          _buildHistoryRow(
            icon: Icons.scale_outlined,
            title: 'Tare Weight',
            value: item['tareWeight'] ?? '-',
          ),
          10.SH,
          _buildHistoryRow(
            icon: Icons.monitor_weight_outlined,
            title: 'Gross Weight',
            value: item['grossWeight'] ?? '-',
          ),
          10.SH,
          const Divider(
            height: 1,
            color: Color(0xFFDCE7E1),
          ),
          10.SH,
          _buildHistoryRow(
            icon: Icons.calculate_outlined,
            title: 'Net Weight',
            value: item['netWeight'] ?? '-',
            isNetWeight: true,
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // HISTORY ROW
  // ------------------------------------------------

  Widget _buildHistoryRow({
    required IconData icon,
    required String title,
    required String value,
    bool isNetWeight = false,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 17,
          color: isNetWeight
              ? const Color(0xFF27875E)
              : const Color(0xFF779B96),
        ),
        8.SW,
        Expanded(
          child: CommonText(
            text: title,
            fontSize: 11,
            color: greyColor,
            fontWeight: isNetWeight
                ? FontWeight.w600
                : FontWeight.w400,
          ),
        ),
        Flexible(
          child: CommonText(
            text: value,
            textAlign: TextAlign.end,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: isNetWeight
                ? const Color(0xFF27875E)
                : textColor,
          ),
        ),
      ],
    );
  }

  // ------------------------------------------------
  // ENTRY / EXIT TIME
  // ------------------------------------------------

  Widget _buildHistoryTime({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 14,
                color: color,
              ),
              5.SW,
              Expanded(
                child: CommonText(
                  text: title,
                  fontSize: 10,
                  color: greyColor,
                ),
              ),
            ],
          ),
          5.SH,
          CommonText(
            text: value,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // HISTORY STATUS
  // ------------------------------------------------

  Widget _buildHistoryStatus(String status) {
    final isCompleted = status.toLowerCase() == 'completed';

    final statusColor = isCompleted
        ? const Color(0xFF27875E)
        : const Color(0xFFD69B35);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: CommonText(
        text: status,
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color: statusColor,
      ),
    );
  }

  Widget _buildNoHistory() {
    return CommonCard(
      borderRadius: 14,
      elevation: 1,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 25,
      ),
      child: const Center(
        child: Column(
          children: [
            Icon(
              Icons.history_rounded,
              size: 35,
              color: Color(0xFF91ADA2),
            ),
            SizedBox(height: 8),
            CommonText(
              text: 'No Previous History',
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
            SizedBox(height: 5),
            CommonText(
              text: 'No previous weighment records found for this vehicle.',
              fontSize: 11,
              color: greyColor,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------
  // CURRENT VEHICLE DETAIL ROW
  // ------------------------------------------------

  Widget _buildDetailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        children: [
          Icon(
            icon,
            size: 19,
            color: const Color(0xFF779B96),
          ),
          10.SW,
          Expanded(
            child: CommonText(
              text: title,
              fontSize: 13,
              color: const Color(0xFF82918D),
            ),
          ),
          Flexible(
            child: CommonText(
              text: value,
              textAlign: TextAlign.end,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF344B49),
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // EMPTY RESULT
  // ------------------------------------------------

  Widget _buildEmptyResult() {
    return _buildMessageCard(
      icon: Icons.search_off_rounded,
      title: 'No Vehicle Found',
      subtitle: 'Please check the vehicle number and try again.',
    );
  }

  Widget _buildInitialView() {
    return _buildMessageCard(
      icon: Icons.manage_search_rounded,
      title: 'Search Vehicle Details',
      subtitle: 'Enter a registration number to view vehicle information.',
    );
  }

  Widget _buildMessageCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return CommonCard(
      borderRadius: 18,
      elevation: 1,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 30,
      ),
      child: Center(
        child: Column(
          children: [
            Icon(
              icon,
              size: 42,
              color: const Color(0xFF91ADA2),
            ),
            12.SH,
            CommonText(
              text: title,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF344B49),
            ),
            6.SH,
            CommonText(
              text: subtitle,
              textAlign: TextAlign.center,
              fontSize: 12,
              color: const Color(0xFF82918D),
            ),
          ],
        ),
      ),
    );
  }
}

