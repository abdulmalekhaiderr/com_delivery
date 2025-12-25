import 'package:com_delivery/controller/orders/order_datails_controller.dart';
import 'package:com_delivery/core/shared/couston_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../controller/orders/tracking_controller.dart';
import '../../../core/class/handing_data_view.dart';
import '../../../core/constant/app_color.dart';

class OrderTracking extends StatelessWidget {
  const OrderTracking({super.key});

  @override
  Widget build(BuildContext context) {
    OrderDatailsController datailsController=Get.put(OrderDatailsController());
    OrdersTrackingController controller = Get.put(OrdersTrackingController());
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order Tracking",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: AppColor.secaundColor,
          ),
        ),
      ),

      body: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        child:
        GetBuilder<OrdersTrackingController>(
          builder: (controller) => HandingDataView(
            statusResquest: controller.statusRequest,
            widget:
        Column(
          children: [


            // if(controller.orderModul.orderType==0)
                 Expanded(
                   child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: double.infinity,

                child:  GoogleMap(
                  polylines: controller.polylinSet,
                    markers: controller.markers.toSet(),
                    mapType: MapType.normal,
                    initialCameraPosition: controller.cameraPosition!,
                    onMapCreated: (GoogleMapController controllermap) {
                      controller.gmc=controllermap;
                    },
                  ),
                ),
              ),
            Container(

              child: MaterialButton(
                color: AppColor.primaryColor,
                textColor: Colors.white,
                onPressed: (){},child: Text("the Order has  been delivery",style: TextStyle(fontSize: 18),),),
            )

          ],

        ),
          ),
        ),
      ),
    );
  }
}
