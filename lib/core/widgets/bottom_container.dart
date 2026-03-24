import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:invistor_side_asser/core/widgets/primary_button.dart';


import '../utilis/constants/colors.dart';
import '../utilis/constants/responsive.dart';
import '../utilis/constants/sizes.dart';
import '../utilis/constants/text_styles.dart';

Widget bottomContainer({
  required BuildContext context,
  required VoidCallback ontap1,
  required VoidCallback ontap,
}) {
  return Container(
    height: Responsive.h(context, 217),
    width: Responsive.w(context, 390),
    decoration: BoxDecoration(
      color: ColorManger.whiteColor,
      borderRadius: BorderRadiusDirectional.only(
        topEnd: Radius.circular(20),

        topStart: Radius.circular(20),
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Center(
        child: Column(
          children: [
            Text("Get Started", style: StyleManger.startColorS18W600()),
            spaceHeight(10),

            primaryButton(


              context: context,
              text: 'Continue',
              onTap: ontap1,
              color: ColorManger.primaryColor, textStyle: StyleManger.whiteS14W600(),
            ),
            spaceHeight(10),

            primaryButton(
               context: context,
              text: 'Skip',
              onTap: ontap,
              color: ColorManger.containersColor, textStyle: StyleManger.primaryS14W600(),
            ),
          ],
        ),
      ),
    ),
  );
}
