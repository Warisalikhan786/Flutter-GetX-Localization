import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'app_title': 'My Multi Language App',
          'hello': 'Hello',
          'welcome': 'Welcome to our application!',
          'description':
              'This is a demo screen to show multiple language support using GetX.',
          'about': 'About Us',
          'about_desc': 'We provide amazing apps and solutions for you.',
          'services': 'Services',
          'services_desc':
              'Our services cover mobile apps, web apps, and more.',
          'feature1': 'Explore Features',
          'feature2': 'Settings',
          'feature3': 'Contact Us',
          'feature4': 'Customer Support',
          'feature5': 'Language Options',
          'feature6': 'Mobile Access',
          'eng': 'English',
          'ur': 'Urdu',
        },
      };
}
