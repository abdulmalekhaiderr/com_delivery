import 'package:com_delivery/view/screan/auth/forgetpassword/forget_password.dart';
import 'package:com_delivery/view/screan/auth/forgetpassword/reset_password.dart';
import 'package:com_delivery/view/screan/auth/forgetpassword/success_reset_password.dart';
import 'package:com_delivery/view/screan/auth/login.dart';
import 'package:com_delivery/view/screan/home_screan.dart';
import 'package:com_delivery/view/screan/langauge.dart';
import 'package:com_delivery/view/screan/orders/archive.dart';
import 'package:com_delivery/view/screan/orders/order_datails.dart';
import 'package:com_delivery/view/screan/orders/pending.dart';
import 'package:com_delivery/view/screan/orders/tracking.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'core/constant/app_root.dart';
import 'core/middleware/middleware.dart';

List<GetPage<dynamic>>? rootes=[
  GetPage(name: '/', page:()=>
      Language() ,
      middlewares: [
    MyMiddleware1(),
  ]
  ),
  GetPage(name: AppRoot.login, page: () => const Login()),
  GetPage(name: AppRoot.forgetPassword, page: () => const ForgetPassword()),
  GetPage(name: AppRoot.resetPassword, page: () => const ResetPassword()),
  // GetPage(name: AppRoot.verfiyCode, page: () => const VerfiyCode()),
  GetPage(name: AppRoot.successPassword, page: () => const SuccessResetPassword()),
  // ============================= onboarding ========================
  // ================================ home ============================
  GetPage(name: AppRoot.homePage, page: () =>  HomeScrean()),

  // ============================= addess ===============================
  //=============================== order ================================
  GetPage(name: AppRoot.orderpending, page: () =>  Pending1()),
  GetPage(name: AppRoot.orderDatails, page: () =>  OrderDatails()),
  GetPage(name: AppRoot.orderArchive, page: () =>  OrdersArchive()),
  GetPage(name: AppRoot.orderTracking, page: () =>  OrderTracking()),
];


// Map<String, Widget Function(BuildContext)>root={
//   // auth
//   AppRoot.login:(context)=>Login(),
//   AppRoot.signUp:(context)=>SignUp(),
//   AppRoot.forgetPassword:(context)=>ForgetPassword(),
//   AppRoot.verfiyCode:(context)=>VerfiyCode(),
//   AppRoot.resetPassword:(context)=>ResetPassword(),
//   AppRoot.successPassword:(context)=>SuccessResetPassword(),
//   AppRoot.successSignUp:(context)=>SuccessSignUp(),
//   AppRoot.verfiyCodeSignUp:(context)=>VerfitySignUP(),
//   // onboarding
//   AppRoot.onboarding:(context)=>Onboarding(),
// };