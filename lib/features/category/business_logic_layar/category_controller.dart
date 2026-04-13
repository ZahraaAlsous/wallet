import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:wallet/core/theam.dart';
import 'package:wallet/features/category/data_layar/models/category_model.dart';
import 'package:get/get.dart' hide Trans;
import 'package:wallet/features/pocket/business_logic_layar/pocket_controller.dart';
import 'package:wallet/features/pocket/data_layar/models/pocket_model.dart';

class CategoryController extends GetxController {
  RxList<CategoryModel> categories = <CategoryModel>[
    CategoryModel(name: "expenses".tr(), color: TheamColors.colors[0]),
  ].obs;
  PocketController pocketController = Get.put(PocketController());
  int count = 1;
  void addCategory(String category_name) {
    final List<Color> colors = TheamColors.colors;
      if (categories.length ==0) {
        count = 0;
      }

    CategoryModel category = CategoryModel(
      name: category_name,
      color: colors[count % colors.length],
    );
    count += 1;
    categories.add(category);
  }

  RxInt getTotaPocketsByCategory(String categoryName) {
    if (pocketController.pockets
        .where((pocket) => pocket.category == categoryName)
        .isNotEmpty) {
      return pocketController.pockets
          .where((pocket) => pocket.category == categoryName)
          .map((e) => e.price)
          .reduce((sum, e) => sum + e)
          .obs;
    }
    return 0.obs;
  }

  List<PocketModel> getPocketsByCategory(String categoryName) {
    return pocketController.pockets
        .where((pocket) => pocket.category == categoryName)
        .toList();
  }

  List<DropdownMenuItem<String>> dropdownMenuItems() {
    return categories
        .map(
          (category) => DropdownMenuItem<String>(
            alignment: AlignmentGeometry.center,
            value: category.name,
            child: Text(category.name),
          ),
        )
        .toList();
  }

  RxDouble percentTotalPriceForCategory(String categoryName) {
    final double categoryTotal = getTotaPocketsByCategory(
      categoryName,
    ).toDouble();

    final double allTotal = pocketController.totalPrice().toDouble();

    if (allTotal == 0) {
      return 0.0.obs;
    }

    final double percentage = (categoryTotal / allTotal) * 100;
    return percentage.obs;
  }
  void deleteCategory(CategoryModel category) {
    if (pocketController.pockets.isNotEmpty) {
      log("main before" + pocketController.pockets.first.title);

      pocketController.pockets.removeWhere(
        (pocket) => pocket.category == category.name,
      );
    }
    categories.removeWhere((cat) => category.name == cat.name);
  }
}
