// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService extends GetxService {
  static const String _languageCodeKey = "languageCode";
  static const String _countryCodeKey = "countryCode";

  late Locale _currentLocale;

  Future<LanguageService> init() async {
    final prefs = await SharedPreferences.getInstance();

    final langCode = prefs.getString(_languageCodeKey) ?? "en";
    final countryCode = prefs.getString(_countryCodeKey) ?? "US";

    _currentLocale = Locale(langCode, countryCode);
    return this;
  }

  void changeLanguage(String languageCode, String countryCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageCodeKey, languageCode);
    await prefs.setString(_countryCodeKey, countryCode);

    final locale = Locale(languageCode, countryCode);
    _currentLocale = locale;

    Get.updateLocale(locale);
  }

  Locale get defaultLocale => _currentLocale;
}
