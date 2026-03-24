import 'package:flutter/cupertino.dart';

import '../utilis/constants/colors.dart';
import '../utilis/constants/responsive.dart';
import '../utilis/constants/sizes.dart';
import '../utilis/constants/text_styles.dart';

Widget primaryButton({
  IconData? icon,
  required
textStyle,
  required BuildContext context,
  required String text,
  required VoidCallback onTap,
  required Color color,
}) {
  return Center(
    child: GestureDetector(
      onTap:  onTap  ,
      child: Container(
        height: Responsive.h(context, 56),
        width:double.infinity,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, color: ColorManger.whiteColor),
                spaceWidth(10),
              ],
              Text(
                text,
                style: textStyle
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
