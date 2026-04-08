import 'package:flutter/material.dart';
import "paginaprincipal.dart";

class Metodosauxiliares{

  static void navegacion(context){
    Navigator.push(context,MaterialPageRoute(
        builder: (context) => paginaprincipal(),),);
  }

   static double convertirATextoNumerico(String input) {
    if (input.contains(',')) {
      input = input.replaceAll(',', '.');
    }
    return double.parse(input);
  }

  static void calculadora(context, List resultados, 
                          TextEditingController distancia,
                          TextEditingController preco,
                          TextEditingController consumo,
                          TextEditingController velocidad){
    if(distancia.text == "" || preco.text == "" || consumo.text == "" || velocidad.text==""){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Campo vacío"),),
);
    }
    else{
      double d = convertirATextoNumerico(distancia.text);
      double p = convertirATextoNumerico(preco.text);
      double c = convertirATextoNumerico(consumo.text);
      double v = convertirATextoNumerico(velocidad.text);
      double custo = (d / c) * p;
      double tiempo = d / v;
      resultados.add({
        "custo": custo.toStringAsFixed(2),
        "tiempo": tiempo.toStringAsFixed(2),
      });
      distancia.clear();
      preco.clear();
      consumo.clear();
      velocidad.clear();
    }
  }
}