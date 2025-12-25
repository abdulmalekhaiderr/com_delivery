import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/home_cotroller.dart';
import '../../core/class/handing_data_view.dart';
import '../../core/constant/app_root.dart';
import '../widget/custom_app.dart';
import '../widget/pagehome/custom_card.dart';
import '../widget/pagehome/custom_categories_list.dart';
import '../widget/pagehome/custom_items.dart';
import '../widget/pagehome/customtitle.dart';
class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    HomeControllerImp controllerImp = Get.put(HomeControllerImp());

    return Scaffold(
      body: GetBuilder<HomeControllerImp>(
        builder: (controller) => Container(
            margin: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: ListView(
              children: [
                // CustomApp(
                //   titleApp: "find product",
                //   onPressedIcon: () {
                //
                //   },
                //   onPressedIconSeach: () {
                //     controller.onSearchItems();
                //   },
                //   onPressedIconfavorite: () {
                //     Get.toNamed(AppRoot.myfavorite);
                //   },
                //   onChangeitems: (val){
                //     controller.chackSearch(val);
                //
                //   },
                //   controllertexe: controller.search!,
                // ),
                CustomAppBar(
                  mycontroller: controller.search!,
                  titleappbar: "Find Product ",
                  // onPressedIcon: () {},
                  onPressedSearch: () {
                    controller.onSearchItems();
                  },
                  onChanged: (val) {
                    controller.checkSearch(val);
                  },
                  onPressedIconFavorite: () {
                    Get.toNamed(AppRoot.myfavorite);
                  }
                ),controller.isSearch ?
                // ListItemsSearch(listDataModul: controller.listdata )
                   Text("data") :
        HandingDataView(
          statusResquest: controller.statusRequest,
          widget:  Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                 CustomCard(
                    title: " ${controller.titleHome}",
                    body: " ${controller.bodyhome}",
                  ),
                  const Customtitle(title: "categories"),
                  const CustomCategoriesList(),
                  const Customtitle(title: "Top selling"),
                  const CustomItems(),
                ],)
        ),
              ],
            ),
          ),
        ),
    );
  }
}

// class ListItemsSearch extends GetView<HomeControllerImp> {
//   final List<ItemsModel> listDataModul;
//   const ListItemsSearch({super.key, required this.listDataModul});
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       shrinkWrap: true,
//         physics: NeverScrollableScrollPhysics(),
//         itemCount: listDataModul.length,
//         itemBuilder: (context ,index){
//
//       return InkWell(
//         onTap: (){
//           // controller.gotoProductDatail(listDataModul[index]);
//
//         },
//         child: ListView.builder(
//           shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             itemCount: listDataModul.length,
//             itemBuilder: (context,index )=>Card(
//               child: Row(
//                 children: [
//                   Expanded(child: CachedNetworkImage(imageUrl: "${AppLink.imageitems}/${listDataModul[index].itemImage}"))
//                 ,Expanded(
//                       flex: 2,
//                       child: ListTile(
//                   subtitle: Text("${listDataModul[index].itemPrice}"),
//                   title: Text('${listDataModul[index].itemName}'),))
//                 ],
//               ),
//             )),
//       );
//     });
//   }
// }
