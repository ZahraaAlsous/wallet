import 'package:flutter/material.dart';
import 'package:wallet/core/theam.dart';
import 'package:wallet/features/home/presentation_layar/screens/home_page.dart';
import 'package:wallet/features/Income/presentation_layar/screens/income_view_and_add.dart';
import 'package:wallet/features/home/presentation_layar/widgets/navigation_destination_widget.dart';
import 'package:wallet/features/pocket/presentation_layar/screens/add_pocket_page.dart';
import 'package:wallet/features/category/presentation_layar/screens/category_page.dart';
import 'package:wallet/features/pocket/presentation_layar/screens/pocket_page.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:wallet/features/setting/presentation_layar/screens/setting_page.dart';

class SuperHome extends StatefulWidget {
  const SuperHome({super.key});

  @override
  State<SuperHome> createState() => _SuperHomeState();
}

class _SuperHomeState extends State<SuperHome> {
  int selectedIndex = 3;
  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      SettingPage(),
      AddPocketPage(),
      PocketPage(),
      HomePage(),
      CategoryPage(),
      IncomeViewAndAdd(),
    ];

    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: TheamColors.primaryColor,
        height: 60,
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(color: TheamColors.secondaryColor),
        ) ,
        destinations: [
          NavigationDestinationWidget(icon: Icons.settings, title: "settings".tr()),
          NavigationDestinationWidget(icon: Icons.add, title: "add_expenses".tr()),
          NavigationDestinationWidget(
            icon: Icons.attach_money_rounded,
            title: "expenses".tr(),
          ),
          NavigationDestinationWidget(icon: Icons.home, title: "home".tr()),
          NavigationDestinationWidget(
            icon: Icons.category_rounded,
            title: "titleAppBarCategory".tr(),
          ),
          NavigationDestinationWidget(icon: Icons.wallet, title: "income".tr()),
        ],
      ),
    );
  }
}
