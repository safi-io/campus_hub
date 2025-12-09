import 'package:department_asset_managment/model/departmentModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewModel/controllers/add_dapartment_provider.dart';

class UpdateDepartment extends StatefulWidget {
  final DepartmentModel? dep;
  const UpdateDepartment({super.key, this.dep});

  @override
  State<UpdateDepartment> createState() => _UpdateDepartmentState();
}

class _UpdateDepartmentState extends State<UpdateDepartment> {



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final updateDep = Provider.of<AddDepartmentProvider>(context ,listen: false);

    if(widget.dep!= null){
      // _nameController.text = widget.dep!.DepName;
      // _locationController.text = widget.dep!.DepLocation;
      // _descController.text = widget.dep!.DepDescription;
    }
  }



  @override
  Widget build(BuildContext context) {
    final updateDep = Provider.of<AddDepartmentProvider>(context ,listen: false);
    return Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // TextFormField(controller: _nameController, decoration: InputDecoration(labelText: "Department Name")),
            // TextFormField(controller: _locationController, decoration: InputDecoration(labelText: "Department location")),
            // TextFormField(controller: _descController, decoration: InputDecoration(labelText: "Department Description")),
            
            ElevatedButton(onPressed: ()async{
              updateDep.updateDepartment();
            }, child: Text("update"))
            
          ],
        ),
    );
  }
}
