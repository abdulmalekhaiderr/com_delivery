import 'dart:io';
import 'package:com_delivery/controller/orders/order_pending_controller.dart';
import 'package:com_delivery/view/widget/pagehome/custom_bottom_appbar_home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/home_screan_controller.dart';
import '../../core/constant/app_color.dart';
import '../../core/constant/app_root.dart';

class HomeScrean extends StatelessWidget {
  const HomeScrean({super.key});

  @override
  Widget build(BuildContext context) {
    HomeScreenControllerImp controllerImp = Get.put(HomeScreenControllerImp());
    OrdersPendingController controllerorder = Get.put(OrdersPendingController());
    return GetBuilder<HomeScreenControllerImp>(
      builder: (controller) => Scaffold(
        // floatingActionButton: FloatingActionButton(
        //   backgroundColor: AppColor.primaryColor,
        //   onPressed: () {
        //     Get.toNamed(AppRoot.cart);
        //   },
        //   child: Icon(Icons.shopping_basket_rounded),
        // ),

        // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: const CustomBottomAppbarHome(),

        //
        body: WillPopScope(
          child: controller.listPage.elementAt(controller.currentpage),
          onWillPop: () {
            Get.defaultDialog(
              confirmTextColor: AppColor.secaundColor,
              titleStyle: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: AppColor.secaundColor,
              ),
              cancelTextColor: AppColor.secaundColor2,
              title: "warring",
              middleText: " Do You Want  To Exit The app",
              onCancel: () {},
              buttonColor: AppColor.secaundColor2,
              onConfirm: () {
                exit(0);
              },
            );
            return Future.value(false);
          },
        ),
      ),
    );
  }
}
