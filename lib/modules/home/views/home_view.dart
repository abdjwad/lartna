import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../app/theme/AppTheme.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ارتفاع الشاشة
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppTheme.forestDark, // الخلفية الأساسية داكنة جداً
      resizeToAvoidBottomInset: false, // لمنع تشوه الخلفية عند فتح الكيبورد
      body: Stack(
        children: [
          // 1. الخلفية المتدرجة (Gradient Mesh)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topLeft,
                  radius: 1.5,
                  colors: [
                    AppTheme.forestMedium, // إضاءة خفيفة من الأعلى
                    AppTheme.forestDark,   // سواد في الأسفل
                    AppTheme.charcoalBlack,
                  ],
                ),
              ),
            ),
          ),

          // 2. الزخرفة الهندسية (رسم برمجي خفيف)
          Positioned.fill(
            child: CustomPaint(
              painter: SyrianMosaicPainter(color: AppTheme.goldMedium.withOpacity(0.05)),
            ),
          ),

          // 3. المحتوى الرئيسي
          SafeArea(
            child: Column(
              children: [
                // --- الهيدر (Header) ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("محول الليرة",
                              style: TextStyle(color: AppTheme.goldMedium, fontSize: 14, fontFamily: 'Cairo')),
                          Text("النظام المالي الموحد",
                              style: TextStyle(color: AppTheme.goldLight, fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                        ],
                      ),
                      // زر التصفير بتصميم دائري فخم
                      _buildResetButton(),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // --- سعر الصرف (Floating Pill) ---
                _buildExchangeRateDisplay(),

                const SizedBox(height: 30),

                // --- حقول الإدخال (القائمة الرئيسية) ---
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: AppTheme.charcoalBlack.withOpacity(0.3),
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                      border: Border(top: BorderSide(color: AppTheme.forestLight.withOpacity(0.2), width: 1)),
                    ),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          const SizedBox(height: 30),

                          // 1. العملة القديمة (بطاقة عادية)
                          _buildLuxuryInput(
                            label: "العملة القديمة",
                            symbol: "SYP",
                            hint: "1,000,000",
                            controller: controller.oldSypCtrl,
                            onChanged: controller.onOldChanged,
                            isActive: false,
                          ),

                          // سهم التحويل (مزخرف)
                          _buildDividerIcon(),

                          // 2. العملة الجديدة (البطاقة الذهبية المميزة)
                          _buildLuxuryInput(
                            label: "العملة الجديدة (المتداولة)",
                            symbol: "NEW",
                            hint: "10,000",
                            controller: controller.newSypCtrl,
                            onChanged: controller.onNewChanged,
                            isActive: true, // تفعيل التوهج الذهبي
                            showCopy: true,
                          ),

                          _buildDividerIcon(),

                          // 3. الدولار (بطاقة عادية)
                          _buildLuxuryInput(
                            label: "الدولار الأمريكي",
                            symbol: "USD",
                            hint: "100",
                            controller: controller.usdCtrl,
                            onChanged: controller.onUsdChanged,
                            isActive: false,
                          ),

                          SizedBox(height: h * 0.4), // مساحة للكيبورد
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- المكونات (Widgets) ---

  Widget _buildResetButton() {
    return InkWell(
      onTap: () {
        HapticFeedback.heavyImpact();
        controller.clearAll();
      },
      borderRadius: BorderRadius.circular(50),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.umberDark.withOpacity(0.5),
          shape: BoxShape.circle,
          border: Border.all(color: AppTheme.umberLight.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(color: AppTheme.umberMedium.withOpacity(0.2), blurRadius: 10, spreadRadius: 1)
          ],
        ),
        child: const Icon(Icons.cleaning_services_rounded, color: AppTheme.goldLight, size: 20),
      ),
    );
  }

  Widget _buildExchangeRateDisplay() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.forestDark.withOpacity(0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.forestLight.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // زر التحديث أو مؤشر التحميل
          Obx(() => controller.isLoading.value
              ? const SizedBox(
              width: 20, height: 20,
              child: CircularProgressIndicator(color: AppTheme.goldMedium, strokeWidth: 2)
          )
              : IconButton(
            icon: const Icon(Icons.refresh, color: AppTheme.goldMedium, size: 20),
            onPressed: controller.fetchLiveRate,
            tooltip: "تحديث السعر",
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          )
          ),

          const SizedBox(width: 15),
          const Text("سعر الصرف: ", style: TextStyle(color: AppTheme.goldDark, fontSize: 14, fontFamily: 'Cairo')),

          // حقل السعر
          SizedBox(
            width: 80,
            child: TextField(
              controller: controller.rateCtrl,
              onChanged: controller.updateRate,
              textAlign: TextAlign.center,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(color: AppTheme.goldLight, fontWeight: FontWeight.bold, fontSize: 18),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: "0.0",
                hintStyle: TextStyle(color: Colors.white24),
              ),
            ),
          ),
          const Text("ل.س / \$", style: TextStyle(color: AppTheme.goldMedium, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildDividerIcon() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(width: 40, height: 1, color: AppTheme.goldDark.withOpacity(0.2)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.unfold_more_rounded, color: AppTheme.goldDark, size: 18),
          ),
          Container(width: 40, height: 1, color: AppTheme.goldDark.withOpacity(0.2)),
        ],
      ),
    );
  }

  // --- الحقل الفاخر (The Luxury Input) ---
  Widget _buildLuxuryInput({
    required String label,
    required String symbol,
    required String hint,
    required TextEditingController controller,
    required Function(String) onChanged,
    bool isActive = false,
    bool showCopy = false,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            // إذا كان نشط نعطيه لون ذهبي خفيف جداً، وإلا أخضر غامق
            color: isActive
                ? AppTheme.goldMedium.withOpacity(0.1)
                : AppTheme.forestDark.withOpacity(0.4),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              // حدود ذهبية للمميز، وحدود شفافة للباقي
              color: isActive ? AppTheme.goldMedium.withOpacity(0.6) : AppTheme.forestLight.withOpacity(0.1),
              width: isActive ? 1.5 : 1,
            ),
            boxShadow: isActive ? [
              BoxShadow(color: AppTheme.goldMedium.withOpacity(0.1), blurRadius: 20, spreadRadius: -5)
            ] : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // شريط العنوان الصغير
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                decoration: BoxDecoration(
                  color: isActive ? AppTheme.goldMedium.withOpacity(0.2) : Colors.white.withOpacity(0.02),
                  border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.05))),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(label,
                        style: TextStyle(
                            color: isActive ? AppTheme.goldLight : AppTheme.goldDark,
                            fontSize: 12,
                            fontFamily: 'Cairo'
                        )
                    ),
                    if (showCopy)
                      GestureDetector(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: controller.text));
                          Get.snackbar("نسخ", "تم نسخ القيمة",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: AppTheme.goldMedium,
                              colorText: AppTheme.forestDark,
                              margin: const EdgeInsets.all(20));
                        },
                        child: const Icon(Icons.copy, size: 16, color: AppTheme.goldMedium),
                      )
                  ],
                ),
              ),

              // منطقة الإدخال
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: Row(
                  children: [
                    // رمز العملة (Badge)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isActive ? AppTheme.goldMedium : AppTheme.forestLight.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(symbol,
                          style: TextStyle(
                              color: isActive ? AppTheme.forestDark : AppTheme.goldLight,
                              fontWeight: FontWeight.bold,
                              fontSize: 10
                          )
                      ),
                    ),
                    const SizedBox(width: 15),

                    // حقل النص
                    Expanded(
                      child: TextField(
                        controller: controller,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        onChanged: onChanged,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: isActive ? AppTheme.goldLight : AppTheme.charcoalWhite, // لون النص
                          fontFamily: 'Cairo', // تأكد من وجود الخط
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: hint,
                          hintStyle: TextStyle(color: Colors.white.withOpacity(0.1)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- الرسام (Painter) للزخرفة الخلفية ---
// يرسم خطوطاً هندسية بسيطة مستوحاة من الزخرفة الإسلامية/السورية
class SyrianMosaicPainter extends CustomPainter {
  final Color color;
  SyrianMosaicPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final double step = 60.0; // حجم الوحدة

    for (double x = 0; x < size.width; x += step) {
      for (double y = 0; y < size.height; y += step) {
        // رسم نمط المعين المتشابك (Diamond Pattern)
        Path path = Path();
        path.moveTo(x + step / 2, y);
        path.lineTo(x + step, y + step / 2);
        path.lineTo(x + step / 2, y + step);
        path.lineTo(x, y + step / 2);
        path.close();
        canvas.drawPath(path, paint);

        // نقطة في المنتصف
        canvas.drawCircle(Offset(x + step/2, y + step/2), 2, paint..style = PaintingStyle.fill);
        paint.style = PaintingStyle.stroke; // إعادة للوضع العادي
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}