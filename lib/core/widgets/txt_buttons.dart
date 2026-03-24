import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget textButtons({required VoidCallback onPressed, required String text,required TextStyle textStyle}) {
  return TextButton(onPressed: onPressed, child: Text(text,style: textStyle,));
}
