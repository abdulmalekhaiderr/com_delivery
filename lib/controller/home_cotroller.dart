import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../core/class/StatusResquest.dart';
import '../core/constant/app_root.dart';
import '../core/functions/handlinDatacontroll.dart';
import '../core/servicers/serivces.dart';

abstract class HomeController extends SearchMaxConter {
  initdata();

  getData();

  goToItem(List categories, int selectedcat, int categorie_id);
}

class HomeControllerImp extends HomeController {
  MySerivces serivces = Get.find();
  TextEditingController? search;
  // HomeDate homeDate = HomeDate(Get.find());
  // List<ItemsModel> listData = [];

  // List data = [];
  List categories = [];
  List items = [];
  List setting = [];
  String? lang;

  StatusResquest statusRequest = StatusResquest.non;
  String? username;

  String titleHome="";
  String bodyhome="";
  int? deliverytime;


  initdata() {

    username = serivces.sharedPreferences.getString("username");
    lang = serivces.sharedPreferences.getString("lang");
  }

  @override
  void onInit() {
    search = TextEditingController();
    // FirebaseMessaging.instance.subscribeToTopic("users");
    initdata();

    getData();

    super.onInit();
  }

  @override
  getData() async {
    statusRequest = StatusResquest.loading;
    update();
    // // var response = await homeDate.getData();
    // print("=============================== Controller $response ");
    // statusRequest = handlingData(response);
    // update();
    print(" ===============????????????????????");
    // if (StatusResquest.success == statusRequest) {
    //   print("stat ============= empty");
    //   if (response["status"] == "success") {
    //     categories.addAll(response['categories']["data"]);
    //     items.addAll(response['items']["data"]);
    //     setting.addAll(response['settings']["data"]);
    //    titleHome= setting[0]["setting_titlehome"];
    //    bodyhome= setting[0]["setting_body"];
    //     deliverytime= setting[0]["setting_deliverytime"];
    //     serivces.sharedPreferences.setString("deliverytime", deliverytime.toString());
    //     print(setting);
    //     print("deliverytime====== $deliverytime data");
    //   } else {
    //     statusRequest = StatusResquest.failure;
    //   }
    // }
    update();
  }

  @override
  goToItem(categories, selectedcat, categorie_id) {
    Get.toNamed(
      AppRoot.items,
      arguments: {
        "categories": categories,
        "i": selectedcat,
        "categories_id": categorie_id,
      },
    );
  }
}




class SearchMaxConter extends GetxController{
  // List<ItemsModel> listdata = [];

  late StatusResquest  statusRequest;
  // HomeDate homedata = HomeDate(Get.find());


  getSearch() async {
    statusRequest = StatusResquest.loading;
    // listdata.clear();
    update();
    // var response = await homedata.searchitems(search!.text);
    // print("=============================== Controller $response ");
    // statusRequest = handlingData(response);
    print(" ===============????????????????????");
    // if (StatusResquest.success == statusRequest) {
    //   if (response["status"] == "success") {
    //     listdata.clear();
    //     List datarepon=response["data"];
    //     // listdata.addAll(datarepon.map((e)=>ItemsModel.fromJson(e)));
    //   } else {
    //     statusRequest = StatusResquest.failure;
    //   }
    // }
    update();
  }

  // gotoProductDatail(ItemsModel itemsModel) {
  //   Get.offAllNamed(AppRoot.productdatails,arguments: {
  //     "itemsModel":itemsModel,
  //
  //   });
  // }
  bool isSearch = false;
  TextEditingController? search;
  checkSearch(val) {
    if (val == "") {
      statusRequest = StatusResquest.non;
      isSearch = false;
    }
    update();
  }

  onSearchItems() {
    isSearch = true;
    getSearch();
    update();
  }
}