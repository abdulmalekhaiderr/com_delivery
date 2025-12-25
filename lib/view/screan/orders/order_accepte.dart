import 'package:com_delivery/controller/orders/order_accept_controller.dart';
import 'package:com_delivery/core/class/handing_data_view.dart';
import 'package:com_delivery/view/screan/orders/archive.dart';
import 'package:com_delivery/view/widget/orderwidget/order_accepte_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class OrderAccept extends StatelessWidget {
  const OrderAccept({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrderAcceptController());
    return Scaffold(
      appBar: AppBar(title: Text("Accept orders")),
      body: Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<OrderAcceptController>(
          builder: (controller) => HandingDataView(
            statusResquest: controller.statusRequest,
            widget: ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (BuildContext context, int index) =>
                  OrderAcceptList(orderModul: controller.data[index]),
            ),
          ),
        ),
      ),
    );
  }
}
