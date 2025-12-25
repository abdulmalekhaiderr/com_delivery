import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class PendingData {
  Crud crud;
  PendingData(this.crud);
  getData( ) async {
    var response = await crud.postData(AppLink.viewordespending, {});
    print("====== pendingdata ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }


  getApprove(deliverid,userid, orderid) async {
print("deliverid $deliverid");
print("userid $userid ");
print("orderid $orderid ");
    var response = await crud.postData(AppLink.orderapprove, {
      "deliveryid":deliverid,
      "uesrid":userid.toString(),
      "orderid":orderid.toString()
    });
    print("====== pendingdata ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}