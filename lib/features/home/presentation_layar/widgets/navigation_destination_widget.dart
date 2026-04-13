import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wallet/core/theam.dart';

class NavigationDestinationWidget extends StatelessWidget {
  IconData icon;
  String title;
  NavigationDestinationWidget({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationDestination(
      icon: Icon(icon, color: TheamColors.secondaryColor),
      label: title.tr(),
      
      selectedIcon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: TheamColors.primaryColor),
        ],
      ),
    );
  }
}
