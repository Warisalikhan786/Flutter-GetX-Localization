import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_languages/service.dart';

import 'app_translations.dart';
import 'home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => LanguageService().init());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      translations: AppTranslations(),
      locale: Get.find<LanguageService>().defaultLocale,
      fallbackLocale: const Locale('en', 'US'),
      home: const HomeScreen(),
    );
  }
}
