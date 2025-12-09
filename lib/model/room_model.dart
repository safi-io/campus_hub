import 'package:flutter/cupertino.dart';

class RoomModel{
  final String id;
  final String roomName;
  final String roomType;
  final String roomCapacity;

  RoomModel({
   this.id = '',
    required this.roomName,
     required this.roomType,
   required this.roomCapacity
  });


  Map<String , dynamic> toMap(){
    return {
      'roomName' :roomName,
      'roomType':roomType,
      'roomCapacity': roomCapacity
    };


  }

  factory RoomModel.fromMap(String id , Map<String , dynamic>map){
    return RoomModel( id : id ,
        roomName: map['roomName'],
        roomType: map['roomType'],
        roomCapacity: map['roomCapacity']);
  }
}