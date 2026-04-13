import 'dart:developer';

import 'package:get/get.dart';
import 'package:wallet/features/Income/data_layar/models/income_model.dart';
import 'package:wallet/features/pocket/business_logic_layar/pocket_controller.dart';

class IncomeController extends GetxController {
  RxList<IncomeModel> incomes = <IncomeModel>[].obs;
  PocketController pocketController = Get.put(PocketController());

  void addIncome(IncomeModel income) {
    incomes.add(income);
    log(incomes.last.title);
  }

  RxInt totalAmountIncome() {
    if (incomes.isNotEmpty) {
      return incomes.map((e) => e.amount).reduce((sum, e) => sum + e).obs;
    }
    return 0.obs;
  }

  RxInt haveMonyNow() {
    return (totalAmountIncome().value - pocketController.totalPrice().value)
        .obs;
  }

  void deleteIncome(IncomeModel income) {
    incomes.remove(income);
    if (incomes.isNotEmpty) {
      log(incomes.last.title);
    }
    log("-------------");
  }
}
