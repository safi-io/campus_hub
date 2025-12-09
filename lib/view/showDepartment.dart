import 'package:department_asset_managment/view/rooms.dart';
import 'package:department_asset_managment/view/update_department.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewModel/controllers/add_dapartment_provider.dart';
import 'add_department_feild.dart';

class Showdepartment extends StatefulWidget {
  const Showdepartment({super.key});

  @override
  State<Showdepartment> createState() => _ShowdepartmentState();
}

class _ShowdepartmentState extends State<Showdepartment> {

  final dep23 = AddDepartmentProvider();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();


  //dep23.fetchDep();
    Future.microtask(()=> Provider.of<AddDepartmentProvider>(context , listen: false).fetchDep());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => department_feild_view(),));
      } , child: Icon(Icons.add),),
      body: Consumer<AddDepartmentProvider>(
        builder: (context, value, child) {
          if(value.isLoading){
            return Center(child: CircularProgressIndicator());
          }
          if(value.depEntity.isEmpty){
            return Center(child: Text("No department  add yet"));
          }
           return Center(
             child: ListView.builder(
               itemCount: value.depEntity.length,

               itemBuilder: (context, index) {
                 final dep = value.depEntity[index];
                return Card(
                  color: Colors.black54,
                  child: ListTile(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => RoomScreen(depID: dep.id),));
                    },
                    title: Text(dep.DepName ,style: TextStyle(color: Colors.white),),
                    subtitle: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      Text(dep.DepDescription, style: TextStyle(fontSize: 15 , color: Colors.white),),
                      Text(dep.DepLocation , style: TextStyle(color: Colors.white , fontSize: 15),),
                        IconButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateDepartment(),));
                        }, icon: Icon(Icons.edit,color: Colors.white,))
                    ],),
                  ),
                );
             },),
           );
        },

      ),
    );
  }
}
