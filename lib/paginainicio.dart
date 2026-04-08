import 'package:exav2/metodosauxiliares.dart';
import 'package:flutter/material.dart';
import "boton.dart";

class paginainicio extends StatelessWidget {
  const paginainicio({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Bem Vindo"),
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          margin: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.black,
                child: Icon(Icons.local_gas_station,size: 70,color: Colors.white,),
              ),
              SizedBox(height: 30,),
              Text("CALCULADORA",style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 45,),),
              Text("Custo e Tempo de Viagem",style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 26,),),
              SizedBox(height:10,),
              Text("POR QUE O COMBUSTIVEL TA CARO",style: TextStyle(fontStyle: FontStyle.italic, fontSize: 18,),),
              SizedBox(height:10,),
              SizedBox(height: 30,),
              boton(nome: "ENTRAR", acao:(){Metodosauxiliares.navegacion(context);}),
            ]
          ),
        ),
      );
  }
}