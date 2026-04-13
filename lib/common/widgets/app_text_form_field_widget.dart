import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppTextFormFieldWidget extends StatelessWidget {
  AppTextFormFieldWidget({
    super.key,
    this.keyboardType,
    this.textInputAction,
    this.lableText,
    required this.hintText,
    this.validator,
    this.onChanged,
    this.controller,
    this.readOnly,
    this.suffixIcon,
  });
  TextInputType? keyboardType;
  TextInputAction? textInputAction;
  String? lableText;
  String hintText;
  String? Function(String?)? validator;
  void Function(String)? onChanged;
  TextEditingController? controller;
  bool? readOnly;
  Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.75,
      child: TextFormField(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        readOnly: readOnly ?? false,
        keyboardType: keyboardType ?? TextInputType.text,
        textInputAction: textInputAction ?? TextInputAction.next,
        decoration: InputDecoration(
          labelText: lableText != null ? lableText!.tr() : lableText,
          hintText: hintText.tr(),
          border: OutlineInputBorder(),
          suffixIcon: suffixIcon,
        ),
        onChanged: onChanged,
        validator: validator,
      ),
    );
  }
}
