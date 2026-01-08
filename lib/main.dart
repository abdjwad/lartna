import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_colors.dart';
import 'modules/home/views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Syrian Currency',
      debugShowCheckedModeBanner: false,

      // إعدادات الثيم العامة
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.beigeLight, // لون خلفية التطبيق الأساسي
        primaryColor: AppColors.greenMedium,
        fontFamily: 'Cairo', // يفضل جداً استخدام خط Cairo
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: AppColors.goldMedium,
        ),
      ),

      // إعدادات الروت
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }
}