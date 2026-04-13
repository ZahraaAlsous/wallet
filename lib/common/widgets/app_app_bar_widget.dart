import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wallet/core/theam.dart';

class AppAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  String title;
  AppAppBarWidget({super.key, required this.title});

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title.tr(),
        style: TextStyle(color: TheamColors.secondaryColor),
      ),
      centerTitle: true,
      backgroundColor: TheamColors.primaryColor,
    );
  }
}
