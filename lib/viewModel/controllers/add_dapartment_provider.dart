import 'package:department_asset_managment/model/departmentModel.dart';
import 'package:flutter/cupertino.dart';

import '../service/departmentService.dart';

class AddDepartmentProvider extends ChangeNotifier {
  final depNameController = TextEditingController();
  final depLocationController = TextEditingController();
  final depDescriptionController = TextEditingController();

  bool isLoading = false;

  List<DepartmentModel> depEntity =[];

  DepartmentService _service = DepartmentService();

  Future<void> saveDep() async {
    isLoading = true;
    notifyListeners();

    final Department = DepartmentModel(
      DepName: depNameController.text.trim(),
      DepDescription: depLocationController.text.trim(),
      DepLocation: depDescriptionController.text.trim(),
    );

    await _service.addDepartment(Department);

    isLoading = false;
    notifyListeners();

    //clear feilds

    depNameController.clear();
    depLocationController.clear();
    depDescriptionController.clear();
  }


  Future<void> fetchDep()async{

    isLoading = true;
    notifyListeners();

    depEntity=  await _service.getDepartment();
    print("Departments fetched: ${depEntity.length}");


    isLoading = false;
    notifyListeners();



  }

  Future<void>  updateDepartment()async{
    isLoading = true;
    notifyListeners();

    final updatedDep = DepartmentModel(

      DepName: depNameController.text,
      DepDescription: depDescriptionController.text,
      DepLocation: depLocationController.text,
    );


    await _service.updateDepartment(updatedDep);

    isLoading = false;
    notifyListeners();
  }
}
