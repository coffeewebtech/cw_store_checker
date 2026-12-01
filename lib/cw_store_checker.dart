// ignore_for_file: constant_identifier_names

import 'dart:io';

import 'package:flutter/services.dart';

/// Where the installed APK/IPA came from.
enum Source {
  IS_INSTALLED_FROM_PLAY_STORE,
  IS_INSTALLED_FROM_PLAY_PACKAGE_INSTALLER,
  IS_INSTALLED_FROM_RU_STORE,
  IS_INSTALLED_FROM_LOCAL_SOURCE,
  IS_INSTALLED_FROM_AMAZON_APP_STORE,
  IS_INSTALLED_FROM_HUAWEI_APP_GALLERY,
  IS_INSTALLED_FROM_SAMSUNG_GALAXY_STORE,
  IS_INSTALLED_FROM_SAMSUNG_SMART_SWITCH_MOBILE,
  IS_INSTALLED_FROM_OPPO_APP_MARKET,
  IS_INSTALLED_FROM_XIAOMI_GET_APPS,
  IS_INSTALLED_FROM_VIVO_APP_STORE,
  IS_INSTALLED_FROM_OTHER_SOURCE,
  IS_INSTALLED_FROM_APP_STORE,
  IS_INSTALLED_FROM_TEST_FLIGHT,
  UNKNOWN,
}

/// Resolves the install origin of the current app.
///
/// Maintained fork of the `store_checker` plugin with Swift Package Manager
/// support.
class CwStoreChecker {
  static const MethodChannel _channel = MethodChannel(
    'com.coffeeweb/cw_store_checker',
  );

  /// Returns the [Source] for the currently installed APK/IPA.
  static Future<Source> get getSource async {
    final String? sourceName = await _channel.invokeMethod<String>('getSource');
    if (Platform.isAndroid) {
      if (sourceName == null) {
        return Source.IS_INSTALLED_FROM_LOCAL_SOURCE;
      } else if (sourceName.compareTo('com.android.vending') == 0) {
        return Source.IS_INSTALLED_FROM_PLAY_STORE;
      } else if (sourceName.compareTo('com.google.android.packageinstaller') ==
          0) {
        return Source.IS_INSTALLED_FROM_PLAY_PACKAGE_INSTALLER;
      } else if (sourceName.compareTo('com.amazon.venezia') == 0) {
        return Source.IS_INSTALLED_FROM_AMAZON_APP_STORE;
      } else if (sourceName.compareTo('com.huawei.appmarket') == 0) {
        return Source.IS_INSTALLED_FROM_HUAWEI_APP_GALLERY;
      } else if (sourceName.compareTo('com.sec.android.app.samsungapps') == 0) {
        return Source.IS_INSTALLED_FROM_SAMSUNG_GALAXY_STORE;
      } else if (sourceName.compareTo('com.sec.android.easyMover') == 0) {
        return Source.IS_INSTALLED_FROM_SAMSUNG_SMART_SWITCH_MOBILE;
      } else if (sourceName.compareTo('com.oppo.market') == 0) {
        return Source.IS_INSTALLED_FROM_OPPO_APP_MARKET;
      } else if (sourceName.compareTo('com.xiaomi.mipicks') == 0) {
        return Source.IS_INSTALLED_FROM_XIAOMI_GET_APPS;
      } else if (sourceName.compareTo('com.vivo.appstore') == 0) {
        return Source.IS_INSTALLED_FROM_VIVO_APP_STORE;
      } else if (sourceName.compareTo('ru.vk.store') == 0) {
        return Source.IS_INSTALLED_FROM_RU_STORE;
      } else {
        return Source.IS_INSTALLED_FROM_OTHER_SOURCE;
      }
    } else if (Platform.isIOS || Platform.isMacOS) {
      if (sourceName == null) {
        return Source.UNKNOWN;
      } else if (sourceName.isEmpty) {
        return Source.IS_INSTALLED_FROM_LOCAL_SOURCE;
      } else if (sourceName.compareTo('AppStore') == 0) {
        return Source.IS_INSTALLED_FROM_APP_STORE;
      } else {
        return Source.IS_INSTALLED_FROM_TEST_FLIGHT;
      }
    }
    return Source.UNKNOWN;
  }
}
