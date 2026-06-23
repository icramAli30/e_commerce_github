import 'package:flutter/material.dart';

class AllColors {
  static final primaryColors = Color(0xffEF2A39);
  static final secondaryColors = Color(0xff3C2F2F);
  static final whiteColors = Color(0xffFFFFFF);
  static final lightGreyColors = Color(0xff6A6A6A);
  static final greyColors = Color(0xffF3F4F6);
  static final blackColors = Color(0xff000000);
  static final darkGreyColors = Color(0xff1A1A1A);
  static final goldColors = Color(0xffFFD700);

  // Premium Gradients
  static const primaryGradient = LinearGradient(
    colors: [Color(0xffEF2A39), Color(0xffFF5F6D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const darkGradient = LinearGradient(
    colors: [Color(0xff1A1A1A), Color(0xff3C2F2F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
