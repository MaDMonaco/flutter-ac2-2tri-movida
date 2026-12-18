import 'package:flutter/material.dart';

Widget myButton(String text, VoidCallback func){
  return Padding(
    padding:EdgeInsets.all(10),
    child: ElevatedButton(
      onPressed: func, 
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepOrange
      ),
      child: Text(text, style: TextStyle(color: Colors.white)),
    ),
  );
}
