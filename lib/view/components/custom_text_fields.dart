import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final IconData? suffixIcon;
  final void Function()? onSuffixTap;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final bool showBorder;
  final void Function()? onPrefixTap;
  final bool isNumberInput;
  final TextEditingController? textFieldController;
  final IconData? prefixIcon;
  final bool? isObscure;
  final FormFieldValidator<String>? validator;

  const CustomTextField({
    super.key,
    this.hintText,
    this.suffixIcon,
    this.onSuffixTap,
    this.isObscure,
    this.prefixIcon,
    this.onPrefixTap,
    this.showBorder = true,
    this.isNumberInput = false,
    this.textFieldController,
    this.validator, this.onChanged,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      onFieldSubmitted:onFieldSubmitted ,
      controller: textFieldController,
      validator:validator,
      keyboardType:
      isNumberInput ? TextInputType.number : TextInputType.text,
      obscureText: isObscure ?? false,
      decoration: InputDecoration(
        hintText: hintText,

        // Only show prefix icon when it exists
        prefixIcon: prefixIcon == null
            ? null
            : InkWell(
          onTap: onPrefixTap,
          child: Icon(prefixIcon),
        ),

        // Only show suffix icon when it exists
        suffixIcon: suffixIcon == null
            ? null
            : InkWell(
          onTap: onSuffixTap,
          child: Icon(suffixIcon),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(
            color: showBorder
                ? AppColors.grey
                : Colors.transparent,
            width: 2,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(
            color: showBorder
                ? AppColors.grey
                : Colors.transparent,
            width: 2,
          ),
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(
            color: showBorder
                ? AppColors.grey
                : Colors.transparent,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2.0),
        ),
      ),
    );
  }
}