import 'dart:ui'; // لعمل تأثير الضباب (Blur)
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/AppTheme.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.forestDark, // اللون الأساسي #002623
      body: Stack(
        children: [
          // 1. الخلفية المتدرجة (Gradient Background)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.forestDark,   // #002623
                  AppTheme.forestMedium, // #054239
                  AppTheme.umberDark,    // #260f14 (لمسة دافئة في الزاوية)
                ],
              ),
            ),
          ),

          // 2. دوائر الإضاءة الخلفية (لإبراز الزجاج)
          Positioned(
            top: -100,
            right: -100,
            child: _buildBlurryBlob(300, AppTheme.forestLight.withOpacity(0.3)),
          ),
          Positioned(
            bottom: 50,
            left: -50,
            child: _buildBlurryBlob(250, AppTheme.umberMedium.withOpacity(0.2)),
          ),

          // 3. المحتوى الرئيسي (وسط الشاشة)
          Center(
            child: FadeTransition(
              opacity: controller.fadeAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // --- البطاقة الزجاجية للشعار ---
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        padding: const EdgeInsets.all(40),
                        decoration: BoxDecoration(
                          color: AppTheme.charcoalBlack.withOpacity(0.2), // شفافية داكنة
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: AppTheme.goldMedium.withOpacity(0.3), // إطار ذهبي خافت
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 30,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // الشعار
                            Image.asset(
                              'assets/images/Emblem_of_Syria_(2025–present).svg.png',
                              width: 160,
                              height: 160,
                            ),

                            const SizedBox(height: 30),

                            // النص الرئيسي (ذهبي #b9a779)
                            const Text(
                              "الجمهورية العربية السورية",
                              style: TextStyle(
                                fontFamily: 'Cairo', // تأكد من إضافة الخط
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.goldMedium,
                                letterSpacing: 1,
                              ),
                            ),

                            const SizedBox(height: 10),

                            // الخط الفاصل
                            Container(
                              width: 50,
                              height: 2,
                              color: AppTheme.goldDark,
                            ),

                            const SizedBox(height: 10),

                            // النص الفرعي (أبيض عاجي #edebe0)
                            const Text(
                              "المنظومة المالية الموحدة",
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 14,
                                color: AppTheme.goldLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // --- مؤشر التحميل (Loader) ---
                  const SizedBox(
                    width: 25,
                    height: 25,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(AppTheme.goldMedium),
                      strokeWidth: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 4. حقوق الملكية (Footer)
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "       © 2026 Syrian \n"
                    "Dev:abdalrhman Aljwad",
                style: TextStyle(
                  color: AppTheme.goldLight.withOpacity(0.4),
                  fontSize: 10,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ودجت لرسم الدوائر الخلفية الضبابية
  Widget _buildBlurryBlob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(color: Colors.transparent),
      ),
    );
  }
}