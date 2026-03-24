import 'package:flutter/cupertino.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../utilis/constants/colors.dart';

Widget circleProgress(){
  return CircularPercentIndicator(
    radius: 24,
    lineWidth: 4,
    percent: 0.7,
    progressColor:ColorManger.primaryColor,
    backgroundColor: Color(0xFFE6E6FA),
    circularStrokeCap: CircularStrokeCap.round,
    animation: true,
  );
}