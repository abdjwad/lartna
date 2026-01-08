import 'dart:convert'; // لتحويل الـ JSON
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http; // مكتبة الاتصال
import '../../../app/utils/number_formatter.dart'; // تأكد من المسار

class HomeController extends GetxController {
  final oldSypCtrl = TextEditingController();
  final newSypCtrl = TextEditingController();
  final usdCtrl = TextEditingController();
  final rateCtrl = TextEditingController();

  // متغير لتخزين السعر الحقيقي
  RxDouble exchangeRate = 150.0.obs;

  // حالة التحميل (لإظهار لودينج)
  RxBool isLoading = false.obs;

  bool _isUpdating = false;

  @override
  void onInit() {
    super.onInit();
    rateCtrl.text = NumberFormatter.format(exchangeRate.value);

    // محاولة جلب السعر عند فتح التطبيق
    fetchLiveRate();
  }

  // --- دالة جلب السعر من الإنترنت ---
  Future<void> fetchLiveRate() async {
    isLoading.value = true;
    try {
      // هذا رابط تقريبي لملف JSON الخاص بأسعار الصرف (قد يتغير)
      // ملاحظة: السعر يأتي بالقديم، لذا سنقسمه على 100
      final url = Uri.parse('https://sp-today.com/json/v1/cur/usd.json');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        // فك تشفير البيانات
        var data = jsonDecode(response.body);
        // البيانات غالباً تأتي مصفوفة، نأخذ العنصر الأول
        // الهيكلية عادة: {"buy": "14500", "sell": "14600", ...}

        // لنفترض أننا نأخذ سعر المبيع (sell) أو الشراء (buy)
        // أحياناً تأتي كـ List وأحياناً كـ Map حسب المصدر
        double rateOld = 0.0;

        if (data is List && data.isNotEmpty) {
          rateOld = double.tryParse(data[0]['sell'].toString().replaceAll(',', '')) ?? 0.0;
        } else if (data is Map) {
          rateOld = double.tryParse(data['sell'].toString().replaceAll(',', '')) ?? 0.0;
        }

        if (rateOld > 0) {
          // معادلة تحويل السعر القديم للجديد (تقسيم 100)
          double rateNew = rateOld / 100;

          exchangeRate.value = rateNew;
          rateCtrl.text = NumberFormatter.format(rateNew);

          // تحديث الحقول إذا كان هناك قيم مكتوبة
          if(usdCtrl.text.isNotEmpty) onUsdChanged(usdCtrl.text);

          Get.snackbar("تم التحديث", "تم جلب سعر الصرف: $rateOld ل.س",
              backgroundColor: Colors.green.withOpacity(0.8), colorText: Colors.white);
        }
      } else {
        throw Exception("فشل الاتصال");
      }
    } catch (e) {
      // في حال الفشل (أو لا يوجد نت)
      Get.snackbar("خطأ", "تعذر جلب السعر، تأكد من الإنترنت",
          backgroundColor: Colors.redAccent.withOpacity(0.8), colorText: Colors.white);
      print("Error fetching rate: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ... (باقي دوال الحساب onOldChanged, onNewChanged, updateRate كما هي)

  void updateRate(String val) {
    exchangeRate.value = NumberFormatter.parse(val);
    if (usdCtrl.text.isNotEmpty) onUsdChanged(usdCtrl.text);
  }

  void onOldChanged(String val) {
    if (_isUpdating) return;
    _isUpdating = true;
    double oldVal = NumberFormatter.parse(val);
    double newVal = oldVal / 100;
    double usdVal = (exchangeRate.value > 0) ? newVal / exchangeRate.value : 0.0;
    newSypCtrl.text = NumberFormatter.format(newVal);
    usdCtrl.text = NumberFormatter.format(usdVal);
    _isUpdating = false;
  }

  void onNewChanged(String val) {
    if (_isUpdating) return;
    _isUpdating = true;
    double newVal = NumberFormatter.parse(val);
    double oldVal = newVal * 100;
    double usdVal = (exchangeRate.value > 0) ? newVal / exchangeRate.value : 0.0;
    oldSypCtrl.text = NumberFormatter.format(oldVal);
    usdCtrl.text = NumberFormatter.format(usdVal);
    _isUpdating = false;
  }

  void onUsdChanged(String val) {
    if (_isUpdating) return;
    _isUpdating = true;
    double usdVal = NumberFormatter.parse(val);
    double newVal = usdVal * exchangeRate.value;
    double oldVal = newVal * 100;
    newSypCtrl.text = NumberFormatter.format(newVal);
    oldSypCtrl.text = NumberFormatter.format(oldVal);
    _isUpdating = false;
  }

  void clearAll() {
    _isUpdating = true;
    oldSypCtrl.clear();
    newSypCtrl.clear();
    usdCtrl.clear();
    _isUpdating = false;
  }
}