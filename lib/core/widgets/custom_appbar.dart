import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utilis/constants/colors.dart';
import '../utilis/constants/text_styles.dart';

PreferredSizeWidget customAppBar({
  required String title,
  VoidCallback? onBack,
  VoidCallback? onAction,
}) {
  return AppBar(
    elevation: 0,
     backgroundColor: ColorManger.whiteColor,
    centerTitle: true,
    leadingWidth: 60, // وسعنا المساحة شوية عشان الـ Avatar ميبقاش مخنوق
    leading: customCircleAvatar(
      iconData: Icons.arrow_back_ios_new,
      onTap: onBack,
    ),
    title: Text(title, style: StyleManger.textGrayS14W600()),
    actions: [
      customCircleAvatar(
        iconData: Icons.tune,
        onTap: onAction,
      ),
      const SizedBox(width: 15),
    ],
  );
}
Widget customCircleAvatar({
  required IconData iconData,
  VoidCallback? onTap,
  double radius = 20,    // حجم الدائرة
  double iconSize = 18,  // حجم الأيقونة
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      // أزلنا الـ margin الموحد واستبدلناه بـ SizedBox خارجي عند الحاجة
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2FF), // أو ColorManger.containersColor
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          iconData,
          color: const Color(0xFF090919), // أو ColorManger.primaryColor
          size: iconSize,
        ),
      ),
    ),
  );
}
