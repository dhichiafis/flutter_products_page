import 'package:flutter/material.dart';


class AppTheme{
  static Color primaryColor=Color(0xff131313);
  static Color secondaryColor=Color(0xff676767);
  static Color borderColor=Color(0xff8a8a8a);
  static Color secondaryBackground=Color(0xffeaeaea);
  static Color backgroundColor=Color(0xffffffff);

  static TextStyle headerText=TextStyle(
    fontSize: 24,
    color: primaryColor,
    fontWeight: FontWeight.bold,
    fontFamily: 'PoppinsRegular'
  );
  static TextStyle largeText=TextStyle(
    fontSize: 16,
    color: primaryColor,
    fontWeight: FontWeight.w600,
    fontFamily: 'PoppinsRegular'
  );
  static TextStyle smallText=TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: secondaryColor,
    fontFamily: 'PoppinsRegular'
  );

}