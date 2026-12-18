import 'package:flutter/material.dart';

myCheckbox(bool escolha, Function alterarCheckBox){
  return Padding(
    padding:EdgeInsets.all(10),
    child: Checkbox(
      value: escolha, 
      onChanged: (valor){
        alterarCheckBox(valor!);
      },
      activeColor: Colors.deepOrange
    ),
  );
}
