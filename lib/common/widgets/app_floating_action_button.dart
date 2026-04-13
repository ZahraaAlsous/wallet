import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wallet/core/theam.dart';

class AppFloatingActionButton extends StatelessWidget {
  String title;
  Widget? content;
  List<Widget>? actions;
  AppFloatingActionButton({
    super.key,
    required this.title,
    this.actions,
    this.content,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) {
            return SingleChildScrollView(
              child: AlertDialog(
                title: Text(title.tr()),
                content: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.4,
                  ),
                  child: content,
                ),
                actions: actions,
              ),
            );
          },
        );
      },
      child: Icon(Icons.add, color: TheamColors.secondaryColor,),
    );
  }
}
