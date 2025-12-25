

import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class OrderDatailsData {
  Crud crud;
  OrderDatailsData(this.crud);
  getData( deliverid )async {
    print(deliverid);
    var response = await crud.postData(AppLink.orderarDatails, {
      "id":deliverid
    });
    print("====== OrderDataulsData ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}