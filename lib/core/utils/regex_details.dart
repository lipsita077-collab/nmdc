/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'package:flutter/services.dart';

class RegXDetails {
  static FilteringTextInputFormatter onlyNumAndText = FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s]'));
  static FilteringTextInputFormatter onlyText = FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'));
  static FilteringTextInputFormatter onlyNumbers = FilteringTextInputFormatter.allow(RegExp(r'\d+'));
  static FilteringTextInputFormatter telephoneNumbers = FilteringTextInputFormatter.allow(RegExp(r'[0-9+-]+'));
  // static FilteringTextInputFormatter telephoneNumbers = FilteringTextInputFormatter.allow(RegExp(r'^\d{10}$'));

  static FilteringTextInputFormatter decimalNumber = FilteringTextInputFormatter.allow(RegExp(r'[0-9]*\.?[0-9]*'));
  static final FilteringTextInputFormatter decimalNumber1 =
  FilteringTextInputFormatter.allow(RegExp(r'[0-9./]'));

  static FilteringTextInputFormatter address = FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s,.-]+'));
  static FilteringTextInputFormatter address1 = FilteringTextInputFormatter.deny(RegExp(r'''[!@#%^&*()`"=+~?\[\]{}:;']'''));

  static FilteringTextInputFormatter onlyNumbersTextSpecialCharacter = FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s!@#\$%\^&\*\(\)_\+\-=\[\]\{\};:\",<>\.\?\/\\|]'));
  static FilteringTextInputFormatter onlyNumAndTextSpecial =
  FilteringTextInputFormatter.allow(RegExp(r'^(?! )[a-zA-Z0-9/]*(?: [a-zA-Z0-9/]+)*$'));
  static FilteringTextInputFormatter onlyTextAndSpecial = FilteringTextInputFormatter.allow(RegExp(
      r'[a-zA-Z/!@#$%^&*(),.?":{}|<>_\- ]')); // previous - /* RegExp(r'^(?! )[a-zA-Z/!@#$%^&*(),.?":{}|<>_-]*(?: [a-zA-Z/!@#$%^&*(),.?":{}|<>_-]+)*$') */
  static FilteringTextInputFormatter textNumDotHyphen =
  FilteringTextInputFormatter.allow(RegExp(r'^(?! )[a-zA-Z0-9.-]*(?: [a-zA-Z0-9.-]+)*$'));
  static FilteringTextInputFormatter templateMessage = FilteringTextInputFormatter.allow(RegExp(r'[ ,~{}A-Za-z0-9]+'));
  static FilteringTextInputFormatter emailValidation = FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9@._\-+]'));
  static FilteringTextInputFormatter vehicleNumberValidate = FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9-]'));
  static FilteringTextInputFormatter onlyNumberDashPlus = FilteringTextInputFormatter.allow(RegExp(r'[0-9\-\+]'));
  static final onlyNumbersWithDot = FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,}$'),);

}

class EmailInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String pattern = r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";
    RegExp regex = RegExp(pattern);

    if (regex.hasMatch(newValue.text)) {
      return newValue;
    } else {
      return oldValue;
    }
  }
}

String formatAadhaar(String aadhaar) {
  // Remove any existing spaces just in case
  final clean = aadhaar.replaceAll(RegExp(r'\s+'), '');

  // Validate length
  if (!RegExp(r'^\d{12}$').hasMatch(clean)) {
    return aadhaar; // return as-is if not valid
  }

  // Insert spaces after every 4 digits (but not at the end)
  return '${clean.substring(0, 4)} ${clean.substring(4, 8)} ${clean.substring(8, 12)}';
}

class AadhaarInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // Remove all non-digits
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');

    // Limit to 12 digits
    final trimmed = digitsOnly.length > 12 ? digitsOnly.substring(0, 12) : digitsOnly;

    // Add space after every 4 digits
    final buffer = StringBuffer();
    for (int i = 0; i < trimmed.length; i++) {
      buffer.write(trimmed[i]);
      if ((i + 1) % 4 == 0 && i + 1 != trimmed.length) {
        buffer.write(' ');
      }
    }

    final formattedText = buffer.toString();

    // Set cursor at the right position
    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
