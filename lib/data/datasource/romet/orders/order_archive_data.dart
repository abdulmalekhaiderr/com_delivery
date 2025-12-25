

import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class OrderArchiveData {
  Crud crud;
  OrderArchiveData(this.crud);
  getData( deliverid)async {
    var response = await crud.postData(AppLink.vieworderarchive, {
      "id":deliverid,
    });
    print("====== arichive ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
  // getRating(  orderid, rating , note)async {
  //   var response = await crud.postData(AppLink.rating, {
  //     "id":orderid.toString(),
  //     "ratinng":rating.toString(),
  //     "note":note.toString()
  //   });
  //   print("====== pending ${response}");
  //   return  response.fold((l)=>l, (r)=>r);
  // }
}