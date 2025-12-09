  import 'package:flutter/cupertino.dart';

  class DepartmentModel{
    final String id ;
    final String DepName;
    final String DepLocation;
    final String DepDescription;

    DepartmentModel(  {
      this.id ='',
      required this.DepName ,
    required this.DepDescription,
    required this.DepLocation,
    });


    Map<String , dynamic> toMap(){
      return {
        'name':DepName,
        'Location': DepLocation,
        'Description':DepDescription
      };
    }

    factory DepartmentModel.fromMap(String id , Map<String , dynamic> map){
      return  DepartmentModel(
          id: id,
          DepName: map['name'],
          DepDescription: map['Description'],
          DepLocation: map['Location']);
    }
  }