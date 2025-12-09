import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:department_asset_managment/model/assetsModel.dart';

class AssetService{

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  Future<void>  addAsset(String roomId , AssetsModel asset)async{
    await _firestore.collection('Room').doc(roomId).collection('Assets').add(asset.toMap());

  }

  Future<void> updateAsset(String roomId, String assetId, AssetsModel asset) async {
    await _firestore.collection('Room').doc(roomId).collection('Assets').doc(assetId).update(asset.toMap());
  }

  Future<void> deleteAsset(String roomId, String assetId) async {
    await _firestore.collection('Room').doc(roomId).collection('Assets').doc(assetId).delete();
  }

  Future<List<AssetsModel>>  AssetModel (String roomId)async{
    final snapShot =     await _firestore.collection('Room').doc(roomId).collection('Assets').get();

    return snapShot.docs.map((doc){
      return AssetsModel.fromMap(doc.id, doc.data());

    }).toList();

  }
}
