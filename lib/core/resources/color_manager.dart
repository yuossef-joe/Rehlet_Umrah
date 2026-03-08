import 'package:flutter/material.dart';

class ColorManager {
  // Primary (Emerald from Tailwind)
  static Color primary = const Color(0xff059669); // emerald-600
  static Color primaryOpacity = const Color(0x80059669); // emerald-600 with 50% opacity
  static Color lightPrimary = const Color(0xff10B981); // emerald-500
  static Color lightPrimaryOpacity = const Color(0xffD1FAE5); // emerald-100
  static Color darkPrimary = const Color(0xff047857); // emerald-700
  
  // Secondary (Amber from Tailwind)
  static Color secondary = const Color(0xffF59E0B); // amber-500
  static Color lightSecondary = const Color(0xffFDE68A); // amber-200
  
  // Grayscale (Tailwind grays)
  static Color darkGrey = const Color(0xff111827); // gray-900
  static Color grey1 = const Color(0xff374151); // gray-700
  static Color grey2 = const Color(0xff6B7280); // gray-500
  static Color grey = const Color(0xff9CA3AF); // gray-400
  static Color lightGrey = const Color(0xffD1D5DB); // gray-300
  static Color iconBackground = const Color(0xffF3F4F6); // gray-100
  static Color grayBackground = const Color(0xffF9FAFB); // gray-50
  
  // Basic colors
  static Color black = const Color(0xff000000);
  static Color white = const Color(0xffFFFFFF);
  static Color whiteOpacity = const Color(0x80FFFFFF);
  
  // Others
  static Color error = const Color(0xffDC2626); // red-600
  static Color errorBackground = const Color(0xffFEF2F2); // red-50
  static Color buttonExplore = const Color(0xffF59E0B); // amber-500
}
