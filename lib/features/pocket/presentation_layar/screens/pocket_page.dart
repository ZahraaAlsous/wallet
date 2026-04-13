import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:wallet/common/widgets/app_app_bar_widget.dart';
import 'package:wallet/common/widgets/app_icon_buttom_widget.dart';
import 'package:wallet/core/theam.dart';
import 'package:wallet/features/category/business_logic_layar/category_controller.dart';
import 'package:wallet/features/pocket/presentation_layar/widgets/app_chart_widget.dart';
import 'package:wallet/features/pocket/business_logic_layar/pocket_controller.dart';
import 'package:wallet/features/category/presentation_layar/screens/view_pocket_for_category.dart';

class PocketPage extends StatelessWidget {
  CategoryController categoryController = Get.put(CategoryController());
  PocketController pocketController = Get.put(PocketController());
  PocketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBarWidget(title: "expenses".tr()),
      body: SingleChildScrollView(
        child: Obx(
          () => Column(
            children: [
              if (pocketController.pockets.isNotEmpty) AppChartWidget(),

              SizedBox(height: 20),

              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: categoryController.categories.length,
                itemBuilder: (context, catIndex) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      // color: Color.fromARGB(255, 143, 204, 198),
                      color: categoryController.categories[catIndex].color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(12),
                          child: Row(
                            children: [
                              AppIconButtomWidget(
                                onPressed: () {
                                  categoryController.deleteCategory(
                                    categoryController.categories[catIndex],
                                  );
                                },
                                icon: Icons.delete,
                              ),

                              Text(
                                categoryController.categories[catIndex].name,
                                style: TextStyle(
                                  color: TheamColors.secondaryColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: TheamColors.secondaryColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  categoryController
                                      .getTotaPocketsByCategory(
                                        categoryController
                                            .categories[catIndex]
                                            .name,
                                      )
                                      .toStringAsFixed(2),
                                  style: TextStyle(
                                    color: TheamColors.secondaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              AppIconButtomWidget(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ViewPocketForCategory(
                                            categoryName: categoryController
                                                .categories[catIndex]
                                                .name,
                                          ),
                                    ),
                                  );
                                },
                                icon: Icons.navigate_next_rounded,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
