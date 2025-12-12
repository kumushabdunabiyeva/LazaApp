
import 'package:flutter/material.dart';
import 'package:just_cloth_exam/colors/app_colors.dart';

class MyField extends StatelessWidget {
  const MyField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
       
        // labelText: 'Username',
        // labelStyle: TextStyle(color: AppColors.darkgrey),
      ),
    );
  }
}