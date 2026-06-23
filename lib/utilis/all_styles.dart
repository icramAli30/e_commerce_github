import 'package:e_commerce/utilis/all_colors.dart';
import 'package:e_commerce/utilis/all_sizes.dart';
import 'package:flutter/material.dart';

class AllStyles {
  static final titleTextStyles = TextStyle(
    fontSize: AllSizes.largeSizes,
    color: AllColors.lightGreyColors,
    fontWeight: FontWeight.w700,
    fontFamily: 'Poppins',
  );
  static final subtitleTextStyles = TextStyle(
    fontSize: AllSizes.mediumSizes,
    color: AllColors.secondaryColors,
    fontWeight: FontWeight.w600,
    fontFamily: 'Poppins',
  );

  static final priceTextStyle = TextStyle(
    fontSize: 18,
    color: AllColors.primaryColors,
    fontWeight: FontWeight.w800,
    fontFamily: 'Poppins',
  );

  static final categoryTextStyle = TextStyle(
    fontSize: 12,
    color: AllColors.lightGreyColors,
    fontWeight: FontWeight.w500,
    fontFamily: 'Poppins',
  );

  static final bannerTitleStyle = TextStyle(
    fontSize: 24,
    color: AllColors.whiteColors,
    fontWeight: FontWeight.w900,
    fontFamily: 'Poppins',
  );
}
