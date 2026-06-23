import 'package:e_commerce/utilis/all_colors.dart';
import 'package:e_commerce/utilis/all_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBotton extends StatelessWidget {
  final String title;
  final VoidCallback ontap;
  const CustomBotton({super.key, required this.title, required this.ontap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        height: 55.0, // Increased height for better accessibility
        width: Get.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AllColors.primaryColors,
          boxShadow: [
            BoxShadow(
              color: AllColors.primaryColors.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: Center(
          child: Text(
            title,
            style: AllStyles.subtitleTextStyles.copyWith(
              color: AllColors.whiteColors,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
