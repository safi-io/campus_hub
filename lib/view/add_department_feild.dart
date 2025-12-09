import 'package:department_asset_managment/view/showDepartment.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewModel/controllers/add_dapartment_provider.dart';

class department_feild_view extends StatelessWidget {
  const department_feild_view({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Consumer<AddDepartmentProvider>(
            builder: (context, value, child) {
              return   Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  TextFormField(
                    controller: value.depNameController,
                    decoration: InputDecoration(
                        label: Text("Department Name"),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(9)
                        )
                    ),
                  ),
                  SizedBox(height: 20,),
                  TextFormField(
                    controller: value.depLocationController,
                    decoration: InputDecoration(
                        label: Text("Department Location"),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(9)
                        )
                    ),
                  ),
                  SizedBox(height: 20,),
                  TextFormField(
                    controller:  value.depDescriptionController,
                    decoration: InputDecoration(
                        label: Text("Department Description"),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(9)
                        )
                    ),
                  ),
                  SizedBox(height: 20,),


                 value.isLoading ? CircularProgressIndicator() :ElevatedButton(
                      style: ElevatedButton.styleFrom(

                          backgroundColor: Colors.blueGrey,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7)
                          )

                      ),
                      onPressed: (){
                        value.saveDep();
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Showdepartment(),));
                      }, child: Text("Add"))



                ],
              );
            },

          ),
        ),
      ),
    );
  }
}
