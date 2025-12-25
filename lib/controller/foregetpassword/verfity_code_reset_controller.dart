import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../core/class/StatusResquest.dart';
import '../../core/constant/app_root.dart';
import '../../core/functions/handlinDatacontroll.dart';
import '../../data/datasource/romet/forgetpassword/verfity_code_reset_data.dart';
abstract class VerfityCoderesetController extends GetxController {
  pageHome(String verfityCode);
  pageSignUp();
  goToForgetPassword();
}

class VerfityCoderesetControllerImp extends VerfityCoderesetController{

late TextEditingController password;
  String? email;
  bool isShowpassowrd=true;
  VerfityCodeResetDate verfityCodeResetDate =VerfityCodeResetDate(Get.find());

  StatusResquest statusResquest =StatusResquest.non;
  showPassowrd(){
    isShowpassowrd=isShowpassowrd==true?false:true;
    update();
  }

  @override
  pageHome(  verfityCode)async {
      statusResquest=StatusResquest.loading;
      update();
      var respons=await verfityCodeResetDate.postData(email!,verfityCode );
      statusResquest= handlingData(respons);
      if(StatusResquest.success==statusResquest){

        if(respons["status"]=="success"){
          // data.addAll(respons["data"] );
          Get.offAllNamed(AppRoot.resetPassword,arguments: {
            "email":email
          });
        }
        else{
          Get.defaultDialog( title: "warring" ,middleText:"not email not find email  uncurrect  " );
          statusResquest= StatusResquest.failure;
        }
        update();
      //
    }
    // Get.toNamed();
  }

  @override
  pageSignUp() {
    Get.toNamed(AppRoot.signUp);
  }
  @override
  void onInit() {
    password=TextEditingController();
    email=Get.arguments["email"];
    super.onInit();
  }
  @override
  void dispose() {
password.dispose();
 super.dispose();
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoot.forgetPassword);
  }


}
