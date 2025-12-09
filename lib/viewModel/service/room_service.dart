import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:department_asset_managment/model/room_model.dart';

class RoomService{

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void>  addRoom( String depId ,RoomModel room)async{
     await _firestore.collection('department').doc(depId).collection('Room').add(room.toMap());

  }


  Future<List<RoomModel>> getRooms(String depId)async{

    final snapShot =  await _firestore.collection('department').doc(depId).collection('Room').get();

    return  snapShot.docs.map((doc){
      return RoomModel.fromMap(doc.id, doc.data());
    }).toList();

  }

}