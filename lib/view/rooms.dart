import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewModel/controllers/room_controller.dart';
import 'RoomAssests.dart';
import 'add_department_feild.dart';

class RoomScreen extends StatelessWidget {
  final String depID;
  const RoomScreen({super.key, required this.depID});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RoomController(depID: depID)..fetchRoom(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Department Rooms"),
        ),
        body: Consumer<RoomController>(
          builder: (context, controller, child) {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  // ---------------------- FORM ----------------------
                  TextField(
                    controller: controller.roomName,
                    decoration: const InputDecoration(
                      labelText: "Room Name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),

                  TextField(
                    controller: controller.roomType,
                    decoration: const InputDecoration(
                      labelText: "Room Type",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),

                  TextField(
                    controller: controller.roomCapacity,
                    decoration: const InputDecoration(
                      labelText: "Room Capacity",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // ---------------------- ADD BUTTON ----------------------
                  ElevatedButton(
                    onPressed: controller.isLoading
                        ? null
                        : () async {
                      await controller.addRoom();
                      controller.fetchRoom();
                    },
                    child: controller.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Add Room"),
                  ),

                  const SizedBox(height: 20),

                  const Divider(),
                  const Text(
                    "Rooms List",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 10),

                  // ---------------------- ROOM LIST ----------------------
                  Expanded(
                    child: controller.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : controller.roomEntity.isEmpty
                        ? const Center(child: Text("No rooms found"))
                        : ListView.builder(
                      itemCount: controller.roomEntity.length,
                      itemBuilder: (context, index) {
                        final room = controller.roomEntity[index];
                        return Card(
                          child: ListTile(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => AssetScreen(roomID: room.id,),));
                            },
                            title: Text(room.roomName),
                            subtitle: Text(
                                "Type: ${room.roomType} | Capacity: ${room.roomCapacity}"),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
