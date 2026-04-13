import 'package:get/get.dart';
import 'package:wallet/features/pocket/data_layar/models/pocket_model.dart';

class PocketController extends GetxController {
  RxList<PocketModel> pockets = <PocketModel>[].obs;

  void addPocket(
    String title,
    int price,
    String selectedCategory,
    DateTime date,
  ) {
    PocketModel pocketNew = PocketModel(
      title: title,
      price: price,
      date: date,
      category: selectedCategory,
    );
    pockets.add(pocketNew);
  }

  RxInt totalPrice() {
    if (pockets.isEmpty) {
      return 0.obs;
    }
    return pockets.map((e) => e.price).reduce((sum, e) => sum + e).obs;
  }

  void deletePocket(PocketModel pocket) {
    pockets.remove(pocket);
  }
}
