import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wallet/features/category/business_logic_layar/category_controller.dart';

class AppChartWidget extends StatelessWidget {
  AppChartWidget({super.key});
  CategoryController categoryController = Get.put(CategoryController());
  RxList<PieChartSectionData> percentsList() {
    final List<PieChartSectionData> sections = [];
    // final List<Color> colors = [
    //   // Colors.blue,
    //   // Colors.green,
    //   // Colors.orange,
    //   // Colors.red,
    //   // Colors.amber,
    //   // --------
    //   Color.fromARGB(255, 143, 204, 198), // اللون الأساسي
    //   Color.fromARGB(255, 255, 182, 193), // وردي فاتح
    //   Color.fromARGB(255, 173, 216, 230), // أزرق فاتح
    //   Color.fromARGB(255, 221, 160, 221), // بنفسجي فاتح
    //   Color.fromARGB(255, 240, 230, 140), // أصفر ذهبي فاتح
    //   Color.fromARGB(255, 152, 251, 152), // أخضر فاتح
    //   Color.fromARGB(255, 250, 128, 114), // سلمون
    //   Color.fromARGB(255, 176, 224, 230), // أزرق مسحوب
    //   // -----------
    //   // Color.fromARGB(255, 143, 204, 198), // اللون الأساسي
    //   // Color.fromARGB(255, 255, 140, 160), // وردي زاهي
    //   // Color.fromARGB(255, 100, 200, 255), // أزرق ساطع
    //   // Color.fromARGB(255, 200, 100, 255), // بنفسجي
    //   // Color.fromARGB(255, 255, 200, 100), // برتقالي ذهبي
    //   // Color.fromARGB(255, 100, 255, 150), // أخضر ليموني
    //   // Color.fromARGB(255, 255, 100, 100), // أحمر فاتح
    //   // Color.fromARGB(255, 180, 220, 255), // أزرق سماوي
    //   // ----------
    //   // Color.fromARGB(255, 143, 204, 198), // الأساسي
    //   // Color.fromARGB(255, 123, 184, 178), // أغمق قليلاً
    //   // Color.fromARGB(255, 163, 224, 218), // أفتح قليلاً
    //   // Color.fromARGB(255, 103, 164, 158), // أغمق أكثر
    //   // Color.fromARGB(255, 183, 244, 238), // أفتح أكثر
    //   // Color.fromARGB(255, 153, 214, 208), // متوسط
    //   // Color.fromARGB(255, 133, 194, 188), // متوسط مائل للغامق
    //   // Color.fromARGB(255, 173, 234, 228), // متوسط مائل للفاتح
    //   // ----------------
    // ];

    for (var i = 0; i < categoryController.categories.length; i++) {
      final category = categoryController.categories[i];
      final percentage = categoryController
          .percentTotalPriceForCategory(category.name)
          .value;

      if (percentage > 0) {
        sections.add(
          PieChartSectionData(
            color: categoryController.categories[i].color,
            value: percentage,
            title:
                '${percentage.toStringAsFixed(0)}% \n ${categoryController.categories[i].name}',
            radius: 60,
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              // edit
              // color: TheamColors.secondaryColor,
              color: Colors.white,
            ),
          ),
        );
      }
    }

    return sections.obs;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.33,
      padding: EdgeInsetsGeometry.only(top: 20),
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          sections: percentsList(),
        ),
      ),
    );
  }
}
