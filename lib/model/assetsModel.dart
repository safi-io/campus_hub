import 'package:cloud_firestore/cloud_firestore.dart';

class AssetsModel{
  final String id;
  final String name;
  final String category;
  final DateTime purchaseDate;
  final String warrantyStatus;
  final String condition;
  final String assigentTo;
  final DateTime createAt;
  final DateTime updateAT;
  final bool isDeleted;

  AssetsModel({ this.id = '',  required this.name,  required this.category, required this.purchaseDate,
    required this.warrantyStatus,required this.condition,required this.assigentTo,required this.createAt,
    required this.updateAT,required this.isDeleted});

  Map<String , dynamic> toMap(){
    return {
      'name':name,
      'category': category,
      'purchaseDate':purchaseDate,
      'warrantyStatus':warrantyStatus,
      'condition':condition,
      'assigentTo':assigentTo,
      'createAt':createAt,
      'updateAT':updateAT,
      'isDeleted':isDeleted,
    };
  }

  factory AssetsModel.fromMap(String id , Map<String , dynamic> map){
    DateTime parseDate(dynamic v){
      if(v is Timestamp){
        return v.toDate();
      }
      if(v is DateTime){
        return v;
      }
      return DateTime.now();
    }

    return AssetsModel(
      id: id,
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      purchaseDate: parseDate(map['purchaseDate']),
      warrantyStatus: map['warrantyStatus'] ?? '',
      condition: map['condition'] ?? '',
      assigentTo: map['assigentTo'] ?? '',
      createAt: parseDate(map['createAt']),
      updateAT: parseDate(map['updateAT']),
      isDeleted: map['isDeleted'] ?? false,
    );
  }
}
