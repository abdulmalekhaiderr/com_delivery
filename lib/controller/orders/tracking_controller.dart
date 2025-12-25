import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:com_delivery/core/constant/app_root.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../core/class/StatusResquest.dart';
import '../../core/functions/getdecodepolylin.dart';
import '../../core/servicers/serivces.dart';
import '../../data/model/orders_modul.dart';
import 'order_accept_controller.dart';

class OrdersTrackingController extends GetxController {
  StatusResquest statusRequest = StatusResquest.non;
  MySerivces mySerivces = Get.find();
  Set<Polyline> polylinSet = {};
  late OrderModul orderModul;

  List<Marker> markers = [];
  GoogleMapController? gmc;
  double? deslat;
  double? deslong;
  double? currentlat;
  double? currentlon;
  CameraPosition? cameraPosition;
  Timer? timer;
  StreamSubscription<Position>? positionStream;

  OrderAcceptController orderAcceptController = Get.find();

  // OrderAcceptController

  getCurrentLocation() {
    cameraPosition = CameraPosition(
      target: LatLng(orderModul.addressLat!, orderModul.addressLong!),
      zoom: 10.4746,
    );

    markers.add(
      Marker(
        markerId: MarkerId("dest"),
        position: LatLng(orderModul.addressLat!, orderModul.addressLong!),
      ),
    );
    positionStream = Geolocator.getPositionStream().listen((
      Position? position,
    ) {
      print("================ position ============");
      currentlat = position!.latitude;
      currentlon = position!.longitude;
      print("currentlon= $currentlon");
      print("currentlat= $currentlat");
      if (gmc != null) {
        gmc!.animateCamera(
          CameraUpdate.newLatLng(LatLng(currentlat!, currentlon!)),
        );
      }
      markers.removeWhere((e) => e.markerId.value == "current");
      markers.add(
        Marker(
          markerId: MarkerId("current"),
          position: LatLng(position!.latitude, position.longitude),
        ),
      );
      update();
    });
  }

  doneDelivery() async {
    statusRequest = StatusResquest.loading;
    update();
    await orderAcceptController.doneDeliver(
      orderModul.orderId,
      orderModul.orderUsersid,
    );
    Get.offAllNamed(AppRoot.homePage);
  }

  refreshLacotion() async {
    Future.delayed(Duration(seconds: 2));
    timer = Timer.periodic(Duration(seconds: 10), (timer) {
      FirebaseFirestore.instance
          .collection("delivery")
          .doc(orderModul!.orderId.toString())
          .set({
            "lat": currentlat,
            "lon": currentlon,
            "deliverid": mySerivces.sharedPreferences.get("id"),
          });
    });
  }

  initPoltlin() async {
    deslong = orderModul.addressLong;
    deslat = orderModul.addressLat;
    print("deslat $deslat");
    print("deslon $deslong");
    await Future.delayed(Duration(seconds: 1));
    polylinSet = await getPolyLine(currentlat, currentlon, deslat, deslong);
  }

  @override
  void onInit() {
    orderModul = Get.arguments["orderModul"];
    getCurrentLocation();
    initPoltlin();
    refreshLacotion();
    // initializData();
    super.onInit();
  }

  @override
  void dispose() {
    gmc!.dispose();
    timer!.cancel();
    positionStream!.cancel();
    super.dispose();
  }
}
