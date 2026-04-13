import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:wallet/common/widgets/app_app_bar_widget.dart';
import 'package:wallet/common/widgets/app_text_form_field_widget.dart';
import 'package:wallet/core/theam.dart';
import 'package:wallet/features/category/business_logic_layar/category_controller.dart';
import 'package:wallet/features/pocket/business_logic_layar/pocket_controller.dart';

class AddPocketPage extends StatelessWidget {
  final _formkey = GlobalKey<FormState>();
  PocketController pocketController = Get.put(PocketController());
  CategoryController categoryController = Get.put(CategoryController());
  String? title;
  String? price;
  String? selectedCategory;
  DateTime? date;

  AddPocketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBarWidget(title: "add_expense".tr()),
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: _formkey,

            child: Column(
              children: [
                SizedBox(height: 16),

                AppTextFormFieldWidget(
                  lableText: "title_expense".tr(),
                  hintText: "hint_expense".tr(),
                  onChanged: (value) {
                    title = value;
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty || value.trim() == "") {
                      return "validatt_null".tr();
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),
                AppTextFormFieldWidget(
                  lableText: "amount".tr(),
                  hintText: "amount".tr(),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    price = value;
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty || value.trim() == "") {
                      return "validatt_null".tr();
                    }
                    final price = int.tryParse(value);
                    if (price! <= 0) {
                      return "invalid_amount".tr();
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),

                AppTextFormFieldWidget(
                  hintText: date != null
                      ? "${date!.day}/${date!.month}/${date!.year}"
                      : "select_date".tr(),
                  readOnly: true,
                  onChanged: (Value) {
                    log(date.toString());
                  },
                  suffixIcon: IconButton(
                    onPressed: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                      );

                      if (pickedDate != null) {
                        date = pickedDate;
                      }
                    },
                    icon: Icon(
                      Icons.calendar_month_rounded,
                      color: TheamColors.primaryColor,
                    ),
                  ),
                ),

                SizedBox(height: 16),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.75,
                  child: DropdownButtonFormField(
                    iconEnabledColor: TheamColors.primaryColor,
                    iconSize: 30,
                    decoration: InputDecoration(
                      hintText: "select_category".tr(),
                      border: OutlineInputBorder(),
                    ),

                    items: categoryController.dropdownMenuItems(),
                    onChanged: (value) {
                      selectedCategory = value;
                    },
                    validator: (value) {
                      if (value == null) {
                        return "validate_category".tr();
                      }
                      return null;
                    },
                  ),
                ),

                SizedBox(height: 16),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.75,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: TheamColors.primaryColor,
                      foregroundColor: TheamColors.secondaryColor,
                    ),
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        pocketController.addPocket(
                          title!,
                          int.parse(price!),
                          selectedCategory!,
                          date!,
                        );
                        _formkey.currentState?.reset();
                      }
                    },
                    child: Text("add_expense".tr()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
