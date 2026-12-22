/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */


import 'package:flutter/material.dart';

extension IntExtension on int? {
  int validate({int value = 0}) {
    return this ?? value;
  }

  // ignore: non_constant_identifier_names
  Widget get SH => SizedBox(
    height: this?.toDouble(),
  );

  // ignore: non_constant_identifier_names
  Widget get SW => SizedBox(
    width: this?.toDouble(),
  );
}