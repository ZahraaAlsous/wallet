import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:wallet/common/widgets/app_app_bar_widget.dart';
import 'package:wallet/core/theam.dart';
import 'package:wallet/features/category/business_logic_layar/category_controller.dart';
import 'package:wallet/features/pocket/business_logic_layar/pocket_controller.dart';
import 'package:wallet/features/pocket/data_layar/models/pocket_model.dart';
import 'package:easy_localization/easy_localization.dart';

class ViewPocketForCategory extends StatelessWidget {
  CategoryController categoryController = Get.put(CategoryController());
  PocketController pocketController = Get.put(PocketController());
  String categoryName;
  ViewPocketForCategory({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBarWidget(title:  'category_expenses'.tr() +"${categoryName}"),
      body: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: TheamColors.secondaryColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
          padding: EdgeInsets.all(12),

          child: ListView.builder(
            itemCount: categoryController
                .getPocketsByCategory(categoryName)
                .length,
            itemBuilder: (context, pocketIndex) {
              PocketModel pocket = categoryController.getPocketsByCategory(
                categoryName,
              )[pocketIndex];
              return Container(
                margin: EdgeInsets.only(bottom: 8),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: TheamColors.cardIncomePocketColor,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: TheamColors.borderCardIncomePocketColor,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        pocketController.deletePocket(pocket);
                      },
                      icon: Icon(Icons.delete),
                    ),
                    Expanded(
                      child: Text(
                        pocket.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: TheamColors.thirdColor,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "${pocket.price!.toString()}",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: TheamColors.amountMoneyColor,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      pocket.date.toString().split(" ")[0],
                      style: TextStyle(
                        fontSize: 12,
                        color: TheamColors.thirdColor,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
