import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final languageService = Get.find<LanguageService>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "app_title".tr,
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// 🌟 Welcome Card
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.deepPurple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("hello".tr,
                        style: const TextStyle(
                            fontSize: 26, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text("welcome".tr,
                        style: const TextStyle(
                            fontSize: 18, color: Colors.black54)),
                    const SizedBox(height: 12),
                    Text("description".tr,
                        style: const TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            /// 📌 Info Cards
            Row(
              children: [
                Expanded(
                  child: Card(
                    color: Colors.blue.shade50,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Icon(Icons.info,
                              color: Colors.blue.shade800, size: 40),
                          const SizedBox(height: 10),
                          Text("about".tr,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 6),
                          Text("about_desc".tr,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Card(
                    color: Colors.green.shade50,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Icon(Icons.miscellaneous_services,
                              color: Colors.green.shade800, size: 40),
                          const SizedBox(height: 10),
                          Text("services".tr,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 6),
                          Text("services_desc".tr,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            /// ⚡ Feature Buttons Grid Style
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildFeatureButton(Icons.star, "feature1".tr),
                _buildFeatureButton(Icons.settings, "feature2".tr),
                _buildFeatureButton(Icons.contact_mail, "feature3".tr),
                _buildFeatureButton(Icons.support, "feature4".tr),
                _buildFeatureButton(Icons.language, "feature5".tr),
                _buildFeatureButton(Icons.phone_android, "feature6".tr),
              ],
            ),
            const SizedBox(height: 40),

            /// 🌍 Language Switch
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple),
                  onPressed: () {
                    languageService.changeLanguage('en', 'US');
                  },
                  child: Text("eng".tr,
                      style: const TextStyle(color: Colors.white)),
                ),
                ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                  onPressed: () {
                    languageService.changeLanguage('ur', 'PK');
                  },
                  child: Text("ur".tr,
                      style: const TextStyle(color: Colors.black)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Helper Widget for Feature Buttons
  Widget _buildFeatureButton(IconData icon, String label) {
    return ElevatedButton.icon(
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(140, 50),
        backgroundColor: Colors.deepPurple.shade100,
        foregroundColor: Colors.black87,
      ),
      onPressed: () {},
    );
  }
}
