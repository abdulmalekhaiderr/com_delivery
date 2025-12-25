
import 'package:com_delivery/view/screan/homePage.dart';
import 'package:com_delivery/view/screan/orders/archive.dart';
import 'package:com_delivery/view/screan/orders/pending.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../view/screan/orders/order_accepte.dart';



abstract class HomeScreenController extends GetxController {
  changePage(int currentpage);
}
class HomeScreenControllerImp extends HomeScreenController {
  int currentpage = 0;


List<Widget> listPage = [
    Pending1(),
  OrdersArchive(),
   OrderAccept(),
  //  OffersView(),
  // Setting()
  ];

  List  bottomappbar = [
    {"title":"pending",
      "icon": Icons.padding
    },
    {"title":"archive",
      "icon":Icons.notifications_active_rounded
    }
    ,{"title":"accepted",
      "icon":Icons.person_2_outlined
    }
    ,{"title":"setting",
      "icon":Icons.settings
    }
  ] ;

  @override
  changePage(int i) {
    currentpage = i;
    update();
  }
}




// abstract class HomeScreanController  extends GetxController{
//   changPage(int currunt);
// }
// class HomeScreanControllerImp extends HomeScreanController{

//   int curruntPage=0;
//   List<Widget> list=[
//     HomeScrean(),
//     Column(
//       children: [
//         Center(child: Text("setting"),),
//       ],
//     ),
//     Column(
//       children: [
//         Center(child: Text("favort"),),
//       ],
//     ),
//     Column(
//       children: [
//         Center(child: Text("fjskd"),),
//       ],
//     ),
//   ];



//   @override
//   changPage( currunt) {
//     curruntPage=currunt;
//     // list[curruntPage];
//     update();
//   }
//   @override
//   void onInit() {

//     super.onInit();
//   }
// }