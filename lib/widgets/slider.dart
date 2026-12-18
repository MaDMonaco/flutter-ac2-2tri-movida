import 'package:flutter/material.dart';

mySlider(double dias, Function alterarSlider){
  return Padding(
    padding:EdgeInsets.all(10),
    child: Slider(
      min: 1,
      max: 30,
      value: dias, 
      onChanged: (valor){
        alterarSlider(valor);
      },
      thumbColor: Colors.deepOrange,
      activeColor: Colors.deepOrange
    ),
  );
}
