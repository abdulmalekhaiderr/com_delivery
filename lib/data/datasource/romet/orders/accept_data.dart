

import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class AcceptData {
  Crud crud;
  AcceptData(this.crud);
  getData( deliverid)async {
    var response = await crud.postData(AppLink.orderarAccepted, {
      "id":deliverid,
    });
    print("====== acceptdata ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
  donDeliver( orderid,userid)async {
    var response = await crud.postData(AppLink.orderarDone, {
      "orderid":orderid.toString(),
      "uesrid":userid.toString()
    });
    print("====== acceptdata ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}