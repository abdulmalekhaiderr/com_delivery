import 'dart:convert';
import 'dart:ui';

import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import "package:http/http.dart" as http ;
Set<Polyline> polylinSet={};
List<LatLng> polylinpointco=[];
PolylinePoints polylinePoints= PolylinePoints(apiKey: "AIzaSyAOTT2cjAnT12UjWC7eUCKN_yk_xn77gSU");

Future<Set<Polyline>> getPolyLine(lat ,log,deslat,deslong)async{
  Set<Polyline> polylinSet={};
  List<LatLng> polylinpointco=[];
  PolylinePoints polylinePoints= PolylinePoints(apiKey: "AIzaSyAOTT2cjAnT12UjWC7eUCKN_yk_xn77gSU");

  String url="https://maps.google.com/maps/api/directions/json?origin=$lat,$log&destination=$deslat,$deslong&key=$polylinePoints";
  var response= await http.post(Uri.parse(url));
  var responsbody= jsonDecode(response.body);
  var point=responsbody["routes"][0]["overview_polyline"]["points"];
  print("==================");
  print("response== $responsbody");
  List<PointLatLng> result=PolylinePoints.decodePolyline(point);
  if(result.isNotEmpty){
    result.forEach((PointLatLng pPointLatLng){
      polylinpointco.add(LatLng(pPointLatLng.longitude,pPointLatLng.latitude));
    });

  }
  Polyline polyline=Polyline(polylineId: PolylineId("value") ,color:Color(0xff3498db),width: 5,points:polylinpointco );
polylinSet.add(polyline);
return polylinSet;
}
