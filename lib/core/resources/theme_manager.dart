import 'package:flutter/material.dart';

import 'package:rehlet_umrah/core/resources/color_manager.dart';
import 'package:rehlet_umrah/core/resources/font_manager.dart';
import 'package:rehlet_umrah/core/resources/style_manager.dart';
import 'package:rehlet_umrah/core/resources/values_manager.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    // main colors
    primaryColor: ColorManager.primary,
    primaryColorLight: ColorManager.lightPrimary,
    primaryColorDark: ColorManager.darkPrimary,
    disabledColor: ColorManager.grey,
    splashColor: ColorManager.lightPrimaryOpacity,
    scaffoldBackgroundColor: ColorManager.grayBackground,
    
    // cardview theme
    cardTheme: CardThemeData(
      color: ColorManager.white,
      shadowColor: ColorManager.grayBackground,
      elevation: AppSize.s1, // shadow-sm
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.s16), // rounded-2xl
      ),
    ),
    
    // app bar theme
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: ColorManager.primary,
      elevation: 0,
      shadowColor: Colors.transparent,
      titleTextStyle: getBoldStyle(
        fontSize: FontSize.s18,
        color: ColorManager.white,
      ),
      iconTheme: IconThemeData(color: ColorManager.white),
      actionsIconTheme: IconThemeData(color: ColorManager.white),
    ),
    
    // button theme
    buttonTheme: ButtonThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.s12), // rounded-xl
      ),
      disabledColor: ColorManager.grey,
      buttonColor: ColorManager.primary,
      splashColor: ColorManager.lightPrimaryOpacity,
    ),

    // elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: getBoldStyle(
          color: ColorManager.white,
          fontSize: FontSize.s16,
        ),
        backgroundColor: ColorManager.primary,
        foregroundColor: ColorManager.white,
        elevation: AppSize.s4,
        shadowColor: ColorManager.lightPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s12), // rounded-xl
        ),
        padding: const EdgeInsets.symmetric(vertical: AppPadding.p14),
      ),
    ),

    // Text theme
    textTheme: TextTheme(
      displayLarge: getBoldStyle(
        color: ColorManager.darkGrey,
        fontSize: FontSize.s24, // text-2xl
      ),
      headlineLarge: getBoldStyle(
        color: ColorManager.darkGrey,
        fontSize: FontSize.s20, // text-xl
      ),
      headlineMedium: getBoldStyle(
        color: ColorManager.darkGrey,
        fontSize: FontSize.s18, // text-lg
      ),
      titleLarge: getBoldStyle(
        color: ColorManager.darkGrey,
        fontSize: FontSize.s16,
      ),
      titleMedium: getMediumStyle(
        color: ColorManager.grey1,
        fontSize: FontSize.s16,
      ),
      titleSmall: getMediumStyle(
        color: ColorManager.grey1,
        fontSize: FontSize.s14, // text-sm
      ),
      bodyLarge: getRegularStyle(
        color: ColorManager.darkGrey,
        fontSize: FontSize.s16,
      ),
      bodyMedium: getRegularStyle(
        color: ColorManager.grey1,
        fontSize: FontSize.s14, // text-sm
      ),
      bodySmall: getRegularStyle(
        color: ColorManager.grey2,
        fontSize: FontSize.s12, // text-xs
      ),
      labelSmall: getBoldStyle(
        color: ColorManager.primary,
        fontSize: FontSize.s12, // text-xs
      ),
    ),

    // input decoration theme (text form field)
    inputDecorationTheme: InputDecorationTheme(
      // content padding
      contentPadding: const EdgeInsets.all(AppPadding.p14),
      filled: true,
      fillColor: ColorManager.grayBackground,

      // hint style
      hintStyle: getRegularStyle(
        color: ColorManager.grey,
        fontSize: FontSize.s14, // text-sm
      ),
      
      // label style
      labelStyle: getBoldStyle(
        color: ColorManager.grey1,
        fontSize: FontSize.s12, // text-xs uppercase in tailwind
      ),
      
      errorStyle: getRegularStyle(color: ColorManager.error),

      // enabled border style
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.lightGrey, width: AppSize.s1),
        borderRadius: BorderRadius.circular(AppSize.s12), // rounded-xl
      ),

      // focused border style
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: ColorManager.primary,
          width: AppSize.s1_5,
        ),
        borderRadius: BorderRadius.circular(AppSize.s12), // rounded-xl
      ),

      // error border style
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.error, width: AppSize.s1_5),
        borderRadius: BorderRadius.circular(AppSize.s12), // rounded-xl
      ),
      
      // focused error border style
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: ColorManager.primary,
          width: AppSize.s1_5,
        ),
        borderRadius: BorderRadius.circular(AppSize.s12), // rounded-xl
      ),
    ),
  );
}
