import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utilis/constants/colors.dart';

Widget customCircleButton({
  required IconData icon,
  required VoidCallback ontap,
}) {
  return InkWell(
    onTap: ontap,
    child: CircleAvatar(
      radius: 16,
      backgroundColor: ColorManger.containersColor,
      child: Center(child: Icon(icon,color: ColorManger.primaryColor,)),
    ),
  );
}
