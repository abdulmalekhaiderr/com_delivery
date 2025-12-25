import 'package:com_delivery/controller/orders/orders_archive_controller.dart';
import 'package:com_delivery/core/class/handing_data_view.dart';
import 'package:com_delivery/core/constant/app_color.dart';
import 'package:com_delivery/core/constant/app_root.dart';
import 'package:com_delivery/data/model/orders_modul.dart';
import 'package:com_delivery/view/widget/orderwidget/order_archive_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

class OrdersArchive extends StatelessWidget {
  const OrdersArchive({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrdersArchiveController());
    return Scaffold(
      appBar: AppBar(title: Text("orders archive ")),
      body: Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<OrdersArchiveController>(
            builder: (controller) => HandingDataView(statusResquest: controller.statusRequest, widget: ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (BuildContext context, int index) =>
                  OrdersArchiveList(orderModul: controller.data[index]),
            ),)
        ),
      ),
    );
  }
}


