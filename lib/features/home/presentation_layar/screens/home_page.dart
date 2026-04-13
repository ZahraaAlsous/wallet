import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:wallet/common/widgets/app_app_bar_widget.dart';
import 'package:wallet/core/theam.dart';
import 'package:wallet/features/Income/business_logic_layar/incom_controller.dart';
import 'package:wallet/features/home/presentation_layar/widgets/Card_money_widget.dart';
import 'package:wallet/features/pocket/business_logic_layar/pocket_controller.dart';
import 'package:easy_localization/easy_localization.dart';


class HomePage extends StatelessWidget {
  IncomeController incomeController = Get.put(IncomeController());
  PocketController pocketController = Get.put(PocketController());

  HomePage({super.key});
String _getFinancialMessage(int balance, int totalIncome, int totalExpenses) {
  if (balance < 0) {
    return "debt_message".tr();
  } else if (totalIncome == 0 && totalExpenses == 0) {
    return "welcome_message".tr(); 
  } else if (balance == 0) {
    return "edge_message".tr();
  } else {
    if (totalIncome > totalExpenses * 2) {
      return "excellent_savings".tr();
    } else if (totalIncome > totalExpenses) {
      return "good_savings".tr(); 
    } else {
      return "caution_message".tr(); 
    }
  }
}

String _getAdditionalMessage(int totalIncome, int totalExpenses) {
  if (totalIncome == 0 && totalExpenses == 0) {
    return "welcome_additional".tr();
  }

  final ratio = totalIncome > 0 ? (totalExpenses / totalIncome) * 100 : 100;

  if (ratio > 90) {
    return "alert_90_percent".tr(); 
  } else if (ratio > 70) {
    return "tip_70_percent".tr();
  } else if (ratio > 50) {
    return "improving_50_percent".tr();
  } else {
    return "excellent_50_percent".tr(); 
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBarWidget(title: "home".tr()),
      body: Obx(() {
        final balance = incomeController.haveMonyNow().value;
        final totalIncome = incomeController.totalAmountIncome().value;
        final totalExpenses = pocketController.totalPrice().value;

        final balanceColor = balance > 0
            ? TheamColors.amountMoneyColor
            : balance < 0
            ? TheamColors.dangersColor
            : TheamColors.EqualColor;

        return Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: balanceColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: balanceColor.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Text(
                    _getFinancialMessage(balance, totalIncome, totalExpenses),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: balanceColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _getAdditionalMessage(totalIncome, totalExpenses),
                    style: TextStyle(
                      fontSize: 14,
                      color: TheamColors.thirdColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            CardMoneyWidget(
              title: "current_balance".tr(),
              amount: balance.toString(),
              color: balanceColor.withOpacity(0.1),
              colorAmount_Icon: balanceColor,
              colorBorder: balanceColor.withOpacity(0.3),
              icon: balance > 0
                  ? Icons.arrow_upward
                  : balance < 0
                  ? Icons.arrow_downward
                  : Icons.remove,
            ),
            // المدخلات الإجمالية
            CardMoneyWidget(
              title: "total_income".tr(),
              amount: "$totalIncome",
              color: TheamColors.homeCardGood,
              colorAmount_Icon: TheamColors.amountMoneyColor,
              colorBorder: TheamColors.homeBorderCardGood,
              icon: Icons.arrow_upward,
            ),

            CardMoneyWidget(
              title: "total_expenses".tr(),
              amount: "$totalExpenses",
              color: TheamColors.homeCardPocket,
              colorAmount_Icon: TheamColors.amountMoneyColorPocket,
              colorBorder: TheamColors.homeBorderCardPocket,
              icon: Icons.arrow_downward,
            ),
          ],
        );
      }),
    );
  }
}
