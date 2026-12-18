import 'package:flutter/material.dart';
import 'widgets/button.dart';
import 'widgets/checkbox.dart';
import 'widgets/segmented.dart';
import 'widgets/slider.dart';
import 'widgets/switch.dart';
 

void main() {
  runApp(const App());
}
 

class App extends StatelessWidget {
  const App({super.key});
 
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainApp(), 
    );
  }
}
 
class MainApp extends StatefulWidget {
  const MainApp({super.key});
 
  @override
  State<MainApp> createState() => _MyHomePageState();
}
 
class _MyHomePageState extends State<MainApp> {
  double valorDia = 120;
  String carro = 'Econômico';
 
  void alterarSegmented(String valor) {
    setState(() {
      carro = valor;
      if (carro == 'Econômico') {
        valorDia = 120;
      } else if (carro == 'SUV') {
        valorDia = 180;
      } else if (carro == 'Luxo') {
        valorDia = 300;
      }
    });
  }
 
  double valorExtra = 0;

  bool seguro = false;
  String mensagemSeguro = "NÃO";
  void alterarSeguro(bool valor) {
    setState(() {
      seguro = valor;
      if (seguro == true) {
        mensagemSeguro = "SIM";
      } else {
        mensagemSeguro = "NÃO";
      }
    });
  }
 
  bool gps = false;
  String mensagemGPS = "NÃO";
  void alterarGPS(bool valor) {
    setState(() {
      gps = valor;
      if (gps == true) {
        mensagemGPS = "SIM";
      } else {
        mensagemGPS = "NÃO";
      }
    });
  }
 
  double dias = 1;
  void quantDias(double valor) {
    setState(() {
      dias = valor.floorToDouble();
    });
  }
 
  double valorTotal = 0;
  void valorTotalDias() {
    setState(() {
      double extraSeguro = 0;
      if (seguro == true){
        extraSeguro = 40;
      }
      double extraGps = 0;
      if (gps == true){
        extraGps = 15;
      }
      double extraMotorista = 0;
      if(add == true){
        extraMotorista = 100;
      }
      
      double valorTotalExtras = extraSeguro + extraGps;
      
      valorTotal = (dias * (valorDia + valorTotalExtras)) + extraMotorista;
    });
  }
  
  bool add = false;
  double adicionalMotorista = 0;
  String mensagemAdd = "NÃO";
  void addMotorista(bool valor) {
    setState(() {
      add = valor;
      if (add == true) {
        mensagemAdd = "SIM";
      } else {
        mensagemAdd = "NÃO";
      }
    });
  }
 
  String descontoAplicado = "0%";
  double valorDesconto = 0;
  double valorComDesconto = 0;
  void descontoFidelidade() {
    setState(() {
      if (dias >= 15) {
        descontoAplicado = "10%";
        valorDesconto = valorTotal * 0.1;
        valorComDesconto = valorTotal - valorDesconto;
      } else if (dias >= 7) {
        descontoAplicado = "5%";
        valorDesconto = valorTotal * 0.05;
        valorComDesconto = valorTotal - valorDesconto;
      } else {
        descontoAplicado = "0%";
        valorDesconto = 0;
        valorComDesconto = valorTotal;
      }
    });
  }
 
  String categoriaCliente = "Cliente Bronze";
  void categorizar() {
    setState(() {
      if (valorTotal > 5000) {
        categoriaCliente = 'Cliente Platinum';
      } else if (valorTotal >= 3001) {
        categoriaCliente = 'Cliente Ouro';
      } else if (valorTotal >= 1001) {
        categoriaCliente = 'Cliente Prata';
      } else {
        categoriaCliente = 'Cliente Bronze';
      }
    });
  }
 
  void mostrarAlert(BuildContext context, String mensagem) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Reserva:'),
          content: Text(mensagem),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Colors.red),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: Colors.lightGreenAccent,
                    content: Text('Reserva realizada com sucesso!', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    duration: Duration(seconds: 3),
                  ),
                );
              },
              child: const Text(
                'Confirmar Reserva',
                style: TextStyle(color: Colors.lightGreen),
              ),
            ),
          ],
        );
      },
    );
  }
 
  String mensagem = "";
 
  void calcular() {
    valorTotalDias();
    descontoFidelidade();
    categorizar();
 
    setState(() {
      mensagem = '''
        - Veículo escolhido: Veículo $carro
        - Quantidade de dias: $dias dias
        - Seguro: $mensagemSeguro
        - GPS: $mensagemGPS
        - Motorista adicional: $mensagemAdd
        - Valor bruto: ${valorTotal.toStringAsFixed(2)}
        - Desconto fidelidade: $descontoAplicado - RS${valorDesconto.toStringAsFixed(2)}
        - Valor final: ${valorComDesconto.toStringAsFixed(2)}
        - Categoria do cliente: $categoriaCliente
      ''';
    });
 
    mostrarAlert(context, mensagem);
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          'MOVIDA =)',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Tipo de carro:', style: TextStyle(fontWeight: FontWeight.bold)),
            segmentedButton(
              'Econômico',
              'SUV',
              'Luxo',
              carro,
              alterarSegmented,
            ),
            Text('Seguro:', style: TextStyle(fontWeight: FontWeight.bold)),
            myCheckbox(seguro, alterarSeguro),
            Text('GPS:', style: TextStyle(fontWeight: FontWeight.bold)),
            myCheckbox(gps, alterarGPS),
            Text('Adicionar motorista:', style: TextStyle(fontWeight: FontWeight.bold)),
            mySwitch(add, addMotorista),
            SizedBox(height: 60),
            Text('${dias.toInt()} dias', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepOrange)),
            mySlider(dias, quantDias),
            myButton('Finalizar Reserva', calcular),
          ],
        ),
      ),
    );
  }
}
