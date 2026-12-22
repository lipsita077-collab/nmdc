/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'dart:developer';

import 'package:flutter/services.dart';

class Toast {
  final String toast;
  final int time;

  Toast(this.toast, {this.time = 5000}) {
    show();
  }

  Map<String, dynamic> get toArg {
    Map<String, dynamic> data = {};

    try {
      if (toast.isNotEmpty) {
        data['toast'] = toast;
      }
    } on Exception catch (e) {
      log("Toast error [ $e]");
    }

    data['time'] = time;

    return data;
  }

  MethodChannel platform = const MethodChannel('toast_channel');

  Future<dynamic> show() {
    try {
      return platform.invokeMethod('toast', toArg);
    } catch (e) {
      rethrow;
    }
  }
}
