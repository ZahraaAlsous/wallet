import 'package:flutter/material.dart';
import 'package:wallet/core/theam.dart';

class AppIconButtomWidget extends StatelessWidget {
  void Function()? onPressed;
  IconData? icon;
  AppIconButtomWidget({super.key, required this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, color: TheamColors.secondaryColor),
    );
  }
}
