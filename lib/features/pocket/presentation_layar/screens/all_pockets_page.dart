import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wallet/features/pocket/business_logic_layar/pocket_controller.dart';

class AllPocketsPage extends StatelessWidget {
  PocketController pocketController = Get.put(PocketController());
  AllPocketsPage({super.key});

  @override
  Widget build(BuildContext context) {
         pocketController.pockets.sort(
      (a, b) => b.date.compareTo(a.date),
    );

    List pockets = pocketController.pockets;
    return Scaffold(
      body: pocketController.pockets.length ==0 ? Text("noo") : ListView.builder(
        itemCount: pocketController.pockets.length,
        itemBuilder: (context, index){
          return Text(pockets[index].title);
        }),
    );
  }
}
