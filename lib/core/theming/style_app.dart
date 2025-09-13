import 'package:fitness_time/core/theming/colors.dart';
import 'package:fitness_time/core/theming/font_wight.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const double horizontalPadding = 24.0;
const double verticalPadding = 25.0;
const double verticalSpaceAfterTitle = 96.0;
const double verticalSpaceAfterForm = 48.0;
const double buttonBorderRadius = 5.0;
const double buttonHeight = 56.0;

class TextStyles {
  static final TextStyle font14Gray = TextStyle(
    fontSize: 14.sp,
    color: ColorsApp.gray,
  );

  static final TextStyle font14Black = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.regular,
    color: ColorsApp.black,
  );

  static final TextStyle font14DarkBlackSemiBold = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.semiBold,
    color: ColorsApp.darkBlack,
  );
  static final TextStyle font18DarkBlack = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.bold,
    color: ColorsApp.darkBlack,
  );

  static final TextStyle font14Red = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.regular,
    color: ColorsApp.red,
  );
  static final TextStyle font18White = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.light,
    color: ColorsApp.whiteColor,
  );

  static final TextStyle font20WhiteBold = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeightHelper.bold,
    color: ColorsApp.whiteColor,
  );

  static final TextStyle font28DarkBlackSemiBold = TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeightHelper.semiBold,
    color: ColorsApp.darkBlack,
  );

  static final TextStyle font28RedBold = TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeightHelper.bold,
    color: ColorsApp.red,
  );
}
