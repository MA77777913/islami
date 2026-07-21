
import 'package:flutter/material.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_text_style.dart';

class SearchFieldWidget extends StatelessWidget {
 final Function(String) onChanged;
  const SearchFieldWidget({super.key,required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (value){
        onChanged(value);
      },
      style: AppTextStyle.bold20,
      decoration: InputDecoration(
        prefixIcon: Image.asset(
          "asstes/image/quran.png",
          color: AppColors.primary,
        ),
        labelText: "Sura Name",
        labelStyle: AppTextStyle.bold16,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: AppColors.primary),
        )
      ),
    );
  }
}
