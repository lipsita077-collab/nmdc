/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */


import 'package:flutter/material.dart';
import 'package:nmdc/core/widgets/common_card.dart';
import 'package:nmdc/core/widgets/common_header_title.dart';
import 'package:nmdc/core/widgets/common_scaffold.dart';
import 'package:nmdc/core/widgets/common_container.dart';
import 'package:nmdc/core/widgets/common_text.dart';


class VehicleDateDetails extends StatefulWidget {
  const VehicleDateDetails({super.key});

  @override
  State<VehicleDateDetails> createState() =>
      _VehicleDateDetailsState();
}

class _VehicleDateDetailsState
    extends State<VehicleDateDetails> {

  static const Color textColor = Color(0xFF344B49);
  static const Color greyColor = Color(0xFF82918D);
  static const Color primaryColor = Color(0xFF547C78);
  static const Color borderColor = Color(0xFFDCE7E1);

  DateTime? fromDate;
  DateTime? toDate;

  bool isFilterApplied = false;

  // Sample data. Replace with API response.
  final List<Map<String, dynamic>> allHistory = [
    {
      'vehicleNumber': 'OD02AB1234',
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
      'vehicleNumber': 'OD02AB1234',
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
      'vehicleNumber': 'OD02AB1234',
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
    {
      'vehicleNumber': 'OD05CD5678',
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
      'vehicleNumber': 'OD05CD5678',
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
  ];

  List<Map<String, dynamic>> get filteredHistory {
    if (!isFilterApplied) {
      return allHistory;
    }

    return allHistory.where((item) {
      final recordDate = _parseDate(item['date']);

      final afterFromDate = fromDate == null ||
          !recordDate.isBefore(_dateOnly(fromDate!));

      final beforeToDate = toDate == null ||
          !recordDate.isAfter(_dateOnly(toDate!));

      return afterFromDate && beforeToDate;
    }).toList()
      ..sort((a, b) =>
          _parseDate(b['date']).compareTo(_parseDate(a['date'])));
  }

  DateTime _parseDate(String date) {
    final parts = date.split('-');

    return DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );
  }

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Select Date';

    return '${date.day.toString().padLeft(2, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.year}';
  }

  Future<void> _selectFromDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: fromDate ?? toDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        fromDate = picked;

        if (toDate != null && toDate!.isBefore(picked)) {
          toDate = null;
        }
      });
    }
  }

  Future<void> _selectToDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: toDate ?? fromDate ?? DateTime.now(),
      firstDate: fromDate ?? DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        toDate = picked;
      });
    }
  }

  void _applyFilter() {
    if (fromDate == null && toDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one date'),
        ),
      );
      return;
    }

    if (fromDate != null &&
        toDate != null &&
        toDate!.isBefore(fromDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('To Date cannot be before From Date'),
        ),
      );
      return;
    }

    setState(() {
      isFilterApplied = true;
    });
  }

  void _clearFilter() {
    setState(() {
      fromDate = null;
      toDate = null;
      isFilterApplied = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      headerHeight: 155,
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFilterSection(),
                  const SizedBox(height: 14),
                  _buildSummarySection(),
                  const SizedBox(height: 18),
                  _buildHistorySection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HEADER

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 15),
        Row(
          children: [
            InkWell(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back, size: 21),
            ),
            const SizedBox(width: 10),
            const CommonHeaderTitle(
              title: 'Vehicle History',
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: Color(0xFF263F46),
            ),
          ],
        ),
        const SizedBox(height: 7),
        const CommonHeaderTitle(
          title: 'View vehicle weighment records by date',
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Color(0xFF536B6C),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  // DATE FILTER

  Widget _buildFilterSection() {
    return CommonCard(
      borderRadius: 16,
      elevation: 3,
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CommonHeaderTitle(
            title: 'Filter By Date',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
          const SizedBox(height: 5),
          const CommonText(
            text: 'Select a date range to find weighment records',
            fontSize: 11,
            color: greyColor,
          ),
          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: _buildDateField(
                  title: 'From Date',
                  date: fromDate,
                  onTap: _selectFromDate,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildDateField(
                  title: 'To Date',
                  date: toDate,
                  onTap: _selectToDate,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _applyFilter,
                  icon: const Icon(Icons.filter_alt_outlined, size: 18),
                  label: const Text('Apply Filter'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton(
                onPressed: _clearFilter,
                style: OutlinedButton.styleFrom(
                  foregroundColor: primaryColor,
                  side: const BorderSide(color: borderColor),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateField({
    required String title,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F8F6),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonText(
              text: title,
              fontSize: 11,
              color: greyColor,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.calendar_month_outlined,
                  size: 16,
                  color: primaryColor,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: CommonText(
                    text: _formatDate(date),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: date == null ? greyColor : textColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // SUMMARY

  Widget _buildSummarySection() {
    final records = filteredHistory;

    final completedCount = records.where(
          (item) => item['status'].toString().toLowerCase() == 'completed',
    ).length;

    final pendingCount = records.where(
          (item) => item['status'].toString().toLowerCase() == 'pending',
    ).length;

    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            title: 'Total Records',
            count: records.length.toString(),
            icon: Icons.receipt_long_outlined,
            color: primaryColor,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildSummaryCard(
            title: 'Completed',
            count: completedCount.toString(),
            icon: Icons.check_circle_outline,
            color: const Color(0xFF27875E),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildSummaryCard(
            title: 'Pending',
            count: pendingCount.toString(),
            icon: Icons.pending_outlined,
            color: const Color(0xFFD69B35),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String count,
    required IconData icon,
    required Color color,
  }) {
    return CommonCard(
      borderRadius: 13,
      elevation: 2,
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 13,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          CommonText(
            text: count,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
          const SizedBox(height: 3),
          CommonText(
            text: title,
            fontSize: 10,
            color: greyColor,
          ),
        ],
      ),
    );
  }

  // HISTORY LIST

  Widget _buildHistorySection() {
    final records = filteredHistory;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const CommonHeaderTitle(
              title: 'Weighment Records',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: textColor,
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
                text: '${records.length} Records',
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: primaryColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        if (records.isEmpty)
          _buildEmptyResult()
        else
          ...records.map(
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
          Row(
            children: [
              const Icon(
                Icons.local_shipping_outlined,
                color: primaryColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CommonText(
                  text: item['vehicleNumber'] ?? '-',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
              _buildStatus(item['status'] ?? 'Completed'),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(
                Icons.calendar_month_outlined,
                size: 14,
                color: greyColor,
              ),
              const SizedBox(width: 5),
              CommonText(
                text: item['date'] ?? '-',
                fontSize: 11,
                color: greyColor,
              ),
              const Spacer(),
              CommonText(
                text: item['transactionNo'] ?? '-',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: primaryColor,
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFE9EFEB)),
          const SizedBox(height: 12),

          _buildWeightRow(
            icon: Icons.scale_outlined,
            title: 'Tare Weight',
            value: item['tareWeight'] ?? '-',
          ),
          const SizedBox(height: 10),
          _buildWeightRow(
            icon: Icons.monitor_weight_outlined,
            title: 'Gross Weight',
            value: item['grossWeight'] ?? '-',
          ),
          const SizedBox(height: 10),

          CommonContainer(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF4EE),
              borderRadius: BorderRadius.circular(9),
            ),
            child: _buildWeightRow(
              icon: Icons.calculate_outlined,
              title: 'Net Weight',
              value: item['netWeight'] ?? '-',
              isNetWeight: true,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildTimeInfo(
                  title: 'Entry Time',
                  value: item['entryTime'] ?? '-',
                  icon: Icons.login_rounded,
                  color: const Color(0xFF27875E),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildTimeInfo(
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

  Widget _buildWeightRow({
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
        const SizedBox(width: 8),
        Expanded(
          child: CommonText(
            text: title,
            fontSize: 11,
            color: isNetWeight ? textColor : greyColor,
            fontWeight: isNetWeight ? FontWeight.w600 : FontWeight.w400,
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

  Widget _buildTimeInfo({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return CommonContainer(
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
              Icon(icon, size: 14, color: color),
              const SizedBox(width: 5),
              Expanded(
                child: CommonText(
                  text: title,
                  fontSize: 10,
                  color: greyColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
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

  Widget _buildStatus(String status) {
    final isCompleted = status.toLowerCase() == 'completed';

    final color = isCompleted
        ? const Color(0xFF27875E)
        : const Color(0xFFD69B35);

    return CommonContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: CommonText(
        text: status,
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }

  Widget _buildEmptyResult() {
    return CommonCard(
      borderRadius: 14,
      elevation: 1,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 30,
      ),
      child: const Center(
        child: Column(
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 40,
              color: Color(0xFF91ADA2),
            ),
            SizedBox(height: 10),
            CommonText(
              text: 'No Records Found',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
            SizedBox(height: 5),
            CommonText(
              text: 'No weighment records found for the selected date range.',
              fontSize: 11,
              color: greyColor,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
