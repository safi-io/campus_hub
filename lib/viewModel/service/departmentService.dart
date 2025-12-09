import 'package:department_asset_managment/model/departmentModel.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DepartmentService {
  final CollectionReference _firestore = FirebaseFirestore.instance.collection(
    "department",
  );

  Future<void> addDepartment(DepartmentModel dep) async {
    await _firestore.add(dep.toMap());
  }

  Future<List<DepartmentModel>> getDepartment() async {
    final snapshot = await _firestore.get();

    return snapshot.docs.map((doc) {
      return DepartmentModel.fromMap(
        doc.id,
        doc.data()! as Map<String, dynamic>,
      );
    }).toList();
  }

  Future<void> updateDepartment(DepartmentModel dep)async{
    try{
      await _firestore.doc(dep.id).update(dep.toMap());
      print('update successfully');

    } catch(e){
      print(e);

    }
  }
}
