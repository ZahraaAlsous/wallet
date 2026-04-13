import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;

import 'package:wallet/common/widgets/app_app_bar_widget.dart';
import 'package:wallet/common/widgets/app_floating_action_button.dart';
import 'package:wallet/common/widgets/app_icon_buttom_widget.dart';
import 'package:wallet/common/widgets/app_text_form_field_widget.dart';
import 'package:wallet/core/theam.dart';
import 'package:wallet/features/category/business_logic_layar/category_controller.dart';
import 'package:easy_localization/easy_localization.dart';

class CategoryPage extends StatelessWidget {
  CategoryController categoryController = Get.put(CategoryController());

  CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    String? categoryName;

    return Scaffold(
      appBar: AppAppBarWidget(title: "titleAppBarCategory"),
      body: Obx(
        () => GridView.builder(
          padding: EdgeInsetsGeometry.all(5),

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 5,
            crossAxisSpacing: 5,
            childAspectRatio: 1,
          ),
          itemCount: categoryController.categories.length,
          itemBuilder: (context, index) {
            return Stack(
              alignment: AlignmentGeometry.topRight,
              children: [
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        categoryController.categories[index].color,
                        categoryController.categories[index].color,
                        categoryController.categories[index].color,
                        categoryController.categories[index].color,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),

                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    categoryController.categories[index].name,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: TheamColors.secondaryColor,
                    ),
                  ),
                ),
                AppIconButtomWidget(
                  onPressed: () {
                    categoryController.deleteCategory(
                      categoryController.categories[index],
                    );
                  },
                  icon: Icons.delete,
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: AppFloatingActionButton(
        title: "addCategory",
        content: 
        
        AppTextFormFieldWidget(
          hintText: "categoryName",
          onChanged: (value) {
            categoryName = value;
          },
          validator: (Value) {
            if (Value == null || Value.trim().isEmpty || Value == "") {
              return "validatt_null".tr();
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('cancel'.tr()),
          ),
          ElevatedButton(
            onPressed: () {
              categoryController.addCategory(categoryName!);
              Navigator.pop(context);
            },
            child: Text("add".tr()),
          ),
        ],
      ),
    );
  }
}
