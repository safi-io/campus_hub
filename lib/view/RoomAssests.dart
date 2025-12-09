import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewModel/controllers/Assets_controller.dart';

class AssetScreen extends StatelessWidget {
  final String roomID;

  const AssetScreen({super.key, required this.roomID});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AssetController(roomID: roomID)..fetchAssets(),
      child: Consumer<AssetController>(
        builder: (context, controller, child) {
          return Scaffold(
            appBar: AppBar(title: const Text("Room Assets")),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                controller.clearEdit();
                _showAssetDialog(context, controller);
              },
              child: const Icon(Icons.add),
            ),
            body: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  const Text(
                    "Assets List",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: controller.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : controller.assetEntity.isEmpty
                            ? const Center(child: Text("No assets found"))
                            : ListView.builder(
                                itemCount: controller.assetEntity.length,
                                itemBuilder: (context, index) {
                                  final asset = controller.assetEntity[index];
                                  return Card(
                                    child: ListTile(
                                      title: Text(asset.name),
                                      subtitle: Text(
                                        "Category: ${asset.category}\nCondition: ${asset.condition}\nAssigned To: ${asset.assigentTo}\nPurchase: ${asset.purchaseDate.toLocal().toString().split(' ')[0]}",
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.edit),
                                            onPressed: () {
                                              controller.startEdit(asset);
                                              _showAssetDialog(context, controller);
                                            },
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.delete),
                                            onPressed: controller.isLoading
                                                ? null
                                                : () async {
                                                    await controller.deleteAsset(asset.id);
                                                  },
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  void _showAssetDialog(BuildContext context, AssetController controller) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(controller.isEditing ? "Update Asset" : "Add Asset"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: controller.assetsName,
                  decoration: const InputDecoration(
                    labelText: "Asset Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: controller.category,
                  decoration: const InputDecoration(
                    labelText: "Category",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: controller.purchaseDate,
                  decoration: const InputDecoration(
                    labelText: "Purchase Date (yyyy-mm-dd)",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: controller.warrantyStatus,
                  decoration: const InputDecoration(
                    labelText: "Warranty Status",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: controller.condition,
                  decoration: const InputDecoration(
                    labelText: "Condition",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: controller.assigentTo,
                  decoration: const InputDecoration(
                    labelText: "Assigned To",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: controller.isLoading
                  ? null
                  : () async {
                      if (controller.isEditing) {
                        await controller.updateAsset();
                      } else {
                        await controller.addAsset();
                      }
                      if (context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
              child: Text(controller.isEditing ? "Update" : "Add"),
            ),
          ],
        );
      },
    );
  }
}
