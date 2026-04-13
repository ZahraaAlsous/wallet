import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:wallet/common/widgets/app_app_bar_widget.dart';
import 'package:wallet/common/widgets/app_floating_action_button.dart';
import 'package:wallet/common/widgets/app_text_form_field_widget.dart';
import 'package:wallet/core/theam.dart';
import 'package:wallet/features/Income/business_logic_layar/incom_controller.dart';
import 'package:wallet/features/Income/data_layar/models/income_model.dart';

class IncomeViewAndAdd extends StatelessWidget {
  IncomeController incomeController = Get.put(IncomeController());
  String? title;
  String? amount;
  DateTime? date;
  IncomeViewAndAdd({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBarWidget(title: "income"),
      body: Obx(
        () => incomeController.incomes.length == 0
            ? Center(
                child: Container(
                  height: 200,
                  width: MediaQuery.of(context).size.width * 0.75,
                  decoration: BoxDecoration(
                    color: TheamColors.primaryColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "مرحباً بك في قسم المدخلات",
                        style: TextStyle(
                          color: TheamColors.primaryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "أتمنى لك رزق وفير",
                        style: TextStyle(
                          color: TheamColors.primaryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                itemCount: incomeController.incomes.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: TheamColors.secondaryColor,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                      ),
                    ),
                    padding: EdgeInsets.all(12),

                    child: Container(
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
                              // pocketController.deletePocket(pocket);
                              incomeController.deleteIncome(
                                incomeController.incomes[index],
                              );
                            },
                            icon: Icon(
                              Icons.delete,
                              color: TheamColors.thirdColor,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              incomeController.incomes[index].title,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: TheamColors.thirdColor,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            // "${pocket.price?.toStringAsFixed(2)}",
                            incomeController.incomes[index].amount.toString(),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: TheamColors.amountMoneyColor,
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            incomeController.incomes[index].date
                                .toString()
                                .split(" ")[0],

                            style: TextStyle(
                              fontSize: 12,
                              color: TheamColors.thirdColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: AppFloatingActionButton(
        title: "add_income".tr(),
        content: Column(
          children: [
            AppTextFormFieldWidget(
              hintText: "income_title".tr(),
              onChanged: (value) {
                title = value;
              },
              validator: (Value) {
                if (Value == null || Value.trim().isEmpty || Value == "") {
                  return "validatt_null".tr();
                }
              },
            ),
            SizedBox(height: 16),
            AppTextFormFieldWidget(
              hintText: "amount".tr(),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                amount = value;
              },
              validator: (Value) {
                if (Value == null || Value.trim().isEmpty || Value == "") {
                  return "validatt_null".tr();
                }
                final amount = int.tryParse(Value);
                if (amount! <= 0) {
                  return "invalid_amount".tr();
                }
                return null;
              },
            ),
            SizedBox(height: 16),

            AppTextFormFieldWidget(
              // edit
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
          ],
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("cancel".tr()),
          ),
          ElevatedButton(
            onPressed: () {
              IncomeModel income = IncomeModel(
                amount: int.parse(amount!),
                date: date!,
                title: title!,
              );
              incomeController.addIncome(income);
              Navigator.pop(context);
            },
            child: Text("add".tr()),
          ),
        ],
      ),
    );
  }
}
