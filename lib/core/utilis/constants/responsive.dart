import 'package:flutter/cupertino.dart';

class Responsive {
  static double w(BuildContext context, double figmaWidth) {
    return MediaQuery.of(context).size.width * (figmaWidth / 390);
  }

  static double h(BuildContext context, double figmaHeight) {
    return MediaQuery.of(context).size.height * (figmaHeight / 844);
  }
}
