import 'package:get/get.dart';
import '../../modules/home/views/home_view.dart';
import '../../modules/splash/views/splash_view.dart';
import '../bindings/home_binding.dart';
import '../bindings/splash_binding.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.fadeIn, // تأثير ظهور ناعم
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(), // تأكد من استدعاء HomeView الذي أنشأناه سابقاً
      binding: HomeBinding(), // تأكد من وجود HomeBinding
      transition: Transition.rightToLeftWithFade, // حركة انزلاق أنيقة
      transitionDuration: const Duration(milliseconds: 600),
    ),
  ];
}