
import '../../../core/class/crud.dart';
import '../../../link_api.dart';

class ItemData {
  Crud crud;
  ItemData(this.crud);
  getData( id ,userid)async {
    var response = await crud.postData(AppLink.items, {"id":id.toString(),"userid":userid});
    print("====== testData ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }

}