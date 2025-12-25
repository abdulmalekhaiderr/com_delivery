import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class CheckemailData{
  Crud crud;
  CheckemailData(this.crud);
  postData ( email )
  async{
    var respons= await crud.postData(AppLink.checkemail , {
      "email":email.toString(),
    });
    return respons.fold((l)=>l,(r)=>r );
  }
}