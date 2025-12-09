import 'package:flutter/material.dart';
import '../../model/assetsModel.dart';
import '../service/assestService.dart';

class AssetController extends ChangeNotifier {
  final String roomID;  // 🔥 Room ID

  AssetController({required this.roomID});

  List<AssetsModel> assetEntity = [];

  // Controllers for TextFields
  final assetsName = TextEditingController();
  final category = TextEditingController();
  final purchaseDate = TextEditingController();
  final warrantyStatus = TextEditingController();
  final condition = TextEditingController();
  final assigentTo = TextEditingController();

  final _assetService = AssetService();

  bool isLoading = false;
  AssetsModel? _editing;
  bool get isEditing => _editing != null;

  // ------------------- ADD ASSET -------------------
  Future<void> addAsset() async {
    if (assetsName.text.isEmpty ||
        category.text.isEmpty ||
        purchaseDate.text.isEmpty ||
        warrantyStatus.text.isEmpty ||
        condition.text.isEmpty ||
        assigentTo.text.isEmpty) {
      return; // You can show a validation message here
    }

    isLoading = true;
    notifyListeners();

    final asset = AssetsModel(
      name: assetsName.text.trim(),
      category: category.text.trim(),
      purchaseDate: DateTime.tryParse(purchaseDate.text.trim()) ?? DateTime.now(),
      warrantyStatus: warrantyStatus.text.trim(),
      condition: condition.text.trim(),
      assigentTo: assigentTo.text.trim(),
      createAt: DateTime.now(),
      updateAT: DateTime.now(),
      isDeleted: false,
    );

    await _assetService.addAsset(roomID, asset);

    // Clear input fields
    assetsName.clear();
    category.clear();
    purchaseDate.clear();
    warrantyStatus.clear();
    condition.clear();
    assigentTo.clear();

    // Refresh asset list
    await fetchAssets();

    isLoading = false;
    notifyListeners();
  }

  void startEdit(AssetsModel asset){
    _editing = asset;
    assetsName.text = asset.name;
    category.text = asset.category;
    purchaseDate.text = asset.purchaseDate.toIso8601String().split('T').first;
    warrantyStatus.text = asset.warrantyStatus;
    condition.text = asset.condition;
    assigentTo.text = asset.assigentTo;
    notifyListeners();
  }

  void clearEdit(){
    _editing = null;
    assetsName.clear();
    category.clear();
    purchaseDate.clear();
    warrantyStatus.clear();
    condition.clear();
    assigentTo.clear();
    notifyListeners();
  }

  Future<void> updateAsset() async {
    if(_editing == null){
      return;
    }
    if (assetsName.text.isEmpty ||
        category.text.isEmpty ||
        purchaseDate.text.isEmpty ||
        warrantyStatus.text.isEmpty ||
        condition.text.isEmpty ||
        assigentTo.text.isEmpty) {
      return;
    }

    isLoading = true;
    notifyListeners();

    final updated = AssetsModel(
      id: _editing!.id,
      name: assetsName.text.trim(),
      category: category.text.trim(),
      purchaseDate: DateTime.tryParse(purchaseDate.text.trim()) ?? _editing!.purchaseDate,
      warrantyStatus: warrantyStatus.text.trim(),
      condition: condition.text.trim(),
      assigentTo: assigentTo.text.trim(),
      createAt: _editing!.createAt,
      updateAT: DateTime.now(),
      isDeleted: false,
    );

    await _assetService.updateAsset(roomID, _editing!.id, updated);

    clearEdit();
    await fetchAssets();

    isLoading = false;
    notifyListeners();
  }

  Future<void> deleteAsset(String assetId) async {
    isLoading = true;
    notifyListeners();
    await _assetService.deleteAsset(roomID, assetId);
    await fetchAssets();
    isLoading = false;
    notifyListeners();
  }

  // ------------------- FETCH ASSETS -------------------
  Future<void> fetchAssets() async {
    isLoading = true;
    notifyListeners();

    assetEntity = await _assetService.AssetModel(roomID);
    print("Assets fetched: ${assetEntity.length}");

    isLoading = false;
    notifyListeners();
  }
}
