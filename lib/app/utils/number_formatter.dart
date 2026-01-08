import 'package:intl/intl.dart';

class NumberFormatter {
  // تعريف الكائن الخاص بالتنسيق
  static final formatter = NumberFormat("#,##0.##", "en_US");

  // دالة تحويل النص إلى رقم (للحسابات)
  static double parse(String text) {
    if (text.isEmpty) return 0.0;
    // حذف الفواصل قبل التحويل لرقم
    return double.tryParse(text.replaceAll(',', '')) ?? 0.0;
  }

  // دالة تحويل الرقم إلى نص (للعرض)
  static String format(double value) {
    if (value == 0) return "";
    return formatter.format(value);
  }
}