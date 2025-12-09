import 'package:department_asset_managment/model/room_model.dart';
import 'package:flutter/material.dart';

import '../service/room_service.dart';

class RoomController extends ChangeNotifier{

  final String depID;

  RoomController({required this.depID});

  List<RoomModel>  roomEntity = [];

  final roomName = TextEditingController();
  final roomType = TextEditingController();
  final roomCapacity = TextEditingController();

  final _roomService = RoomService();

  bool isLoading = false;

  Future<void>  addRoom()async{
    isLoading = true;
    notifyListeners();

    final room = RoomModel(roomName: roomName.text.trim(), roomType: roomType.text.trim(), roomCapacity: roomCapacity.text.trim());

    await _roomService.addRoom(depID, room);

    isLoading= false;
    notifyListeners();

    roomName.clear();
    roomType.clear();
    roomCapacity.clear();




  }

  Future<void> fetchRoom()async{

    isLoading = true;
    notifyListeners();

    roomEntity=  await _roomService.getRooms(depID);
    print("Departments fetched: ${roomEntity.length}");


    isLoading = false;
    notifyListeners();



  }


}