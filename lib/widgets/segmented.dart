import 'package:flutter/material.dart';

segmentedButton(String valor1, String valor2, String valor3, String opcao, Function alterarSegmented){
  return Padding(
    padding:EdgeInsets.all(10),
    child:SegmentedButton<String>(
      segments: [
        ButtonSegment(value: valor1,label: Text(valor1, style: TextStyle(color: Colors.deepOrange))),
        ButtonSegment(value: valor2,label: Text(valor2, style: TextStyle(color: Colors.deepOrange))),
        ButtonSegment(value: valor3,label: Text(valor3, style: TextStyle(color: Colors.deepOrange))),
      ], 
      selected: {opcao},
      onSelectionChanged: (valor){
        alterarSegmented(valor.first);
      },
      style:  SegmentedButton.styleFrom(selectedBackgroundColor: const Color.fromARGB(255, 252, 188, 168), iconColor: Colors.deepOrange),
    ),
  );
}
