import 'package:flutter/material.dart';

class FontConstants {
  static const String fontFamily = 'Inter'; // Changed from Poppins to Inter for a more modern Tailwind look
  static const String fontArabic = 'Nunito';
  static const String fontBrand = 'Hebah';
}

class FontWeightManager {
  static const FontWeight thin = FontWeight.w100;
  static const FontWeight extraLight = FontWeight.w200;
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400; // font-normal
  static const FontWeight medium = FontWeight.w500; // font-medium
  static const FontWeight semiBold = FontWeight.w600; // font-semibold
  static const FontWeight bold = FontWeight.w700; // font-bold
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight black = FontWeight.w900;
}

class FontSize {
  static const double s10 = 10; // text-[10px]
  static const double s12 = 12; // text-xs
  static const double s14 = 14; // text-sm
  static const double s16 = 16; // text-base
  static const double s17 = 17;
  static const double s18 = 18; // text-lg
  static const double s20 = 20; // text-xl
  static const double s22 = 22; 
  static const double s24 = 24; // text-2xl
  static const double s28 = 28;
  static const double s32 = 32; // text-3xl
}
