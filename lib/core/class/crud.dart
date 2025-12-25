
import 'dart:convert';
import 'package:com_delivery/core/class/StatusResquest.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../functions/check_internet.dart';

class Crud {
  Future<Either<StatusResquest, Map>> postData(String linkurl, Map data) async {

      if (await checkInternet()) {
        var response = await http.post(Uri.parse(linkurl), body: data);
        if (response.statusCode == 200 || response.statusCode == 201) {
          Map responsebody = jsonDecode(response.body);
          print(responsebody) ;
          return Right(responsebody);
        } else {
          return const Left(StatusResquest.serverfailure);
        }
      } else {
        return const Left(StatusResquest.offlinefailure);
      }

      return const Left(StatusResquest.serverException);

  }
}


// import 'dart:convert';
// import 'package:dartz/dartz.dart';
// import 'package:e_commercer_shopping/core/functions/check_internet.dart';
// import 'package:http/http.dart' as http;
// import 'StatusResquest.dart';
//
// class Crud{
//   Future<Either<StatusResquest,Map>> postDat(String linkuri,Map date) async{
//    if(await checkInternet()) {
//      var response= await http.post(Uri.parse(linkuri),body: date);
//      print("============= crud $response");
//      if(response.statusCode==200 || response.statusCode==201){
//        print("=========== $response");
//        Map  responsebody=jsonDecode(response.body);
//        print("=========== crud resp $responsebody");
//        return Right(responsebody);
//      }
//      else{
//        return left(StatusResquest.serverfailure);
//      }
//    }else{
//      return left(StatusResquest.failure);
//    }
//   }
// }