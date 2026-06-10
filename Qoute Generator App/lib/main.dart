import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_theme.dart';
import 'package:flutter_application_1/presentation/bindings/home_binding.dart';
import 'package:flutter_application_1/presentation/pages/home_page.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Quote Generator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialBinding: HomeBinding(),
      home: const HomePage(),
    );
  }
}
