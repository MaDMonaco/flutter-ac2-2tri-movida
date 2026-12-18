import 'package:flutter/material.dart';

mySwitch(bool ligado, Function alterarSwitch){
  return Padding(
    padding:EdgeInsets.all(10),
    child: Switch(
      value: ligado, 
      onChanged: (valor){
          alterarSwitch(valor);
      },
      activeColor: Colors.deepOrange
    ),
  );
}
