/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'package:intl/intl.dart';

String formatDateTime(
    dynamic date, {
      bool showDay = false,
      bool showTime = true,
      bool showOnlyDay = false,
    }) {
  if (date == null || date.toString().trim().isEmpty) {
    return '';
  }

  try {
    final dateTime = date is DateTime
        ? date
        : DateTime.parse(date.toString());

    // Show only day name
    if (showOnlyDay) {
      return DateFormat('EEEE').format(dateTime);
    }

    final dayFormat = showDay ? 'EEEE, ' : '';
    final dateFormat = '${dayFormat}dd-MM-yyyy';

    if (!showTime || (dateTime.hour == 0 && dateTime.minute == 0)) {
      return DateFormat(dateFormat).format(dateTime);
    }

    return DateFormat(
      '$dateFormat HH:mm a',
    ).format(dateTime);
  } catch (_) {
    return '';
  }
}

// ********************************************************
// *********************************************************

// Show date and time (default):
//formatDateTime('2026-11-09T09:30:00');
//Output: 09-11-2026 09:30 AM

// Only day
//formatDateTime('2026-11-09', showOnlyDay: true);
// Output: Monday

// Show only date:
// formatDateTime('2026-11-09T09:30:00', showTime: false);
// Output: 09-11-2026

// Show day, date and time:
// formatDateTime('2026-11-09T09:30:00', showDay: true);
// Output: Monday, 09-11-2026 09:30 AM

// Show day and date only:
// formatDateTime('2026-11-09T09:30:00', showDay: true, showTime: false);
// Output: Monday, 09-11-2026

// *********************************************************
// *********************************************************
