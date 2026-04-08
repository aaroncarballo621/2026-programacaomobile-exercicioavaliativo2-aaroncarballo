import 'package:flutter/material.dart';
import "boton.dart";
import "txtfild.dart";
import "metodosauxiliares.dart";

class paginaprincipal extends StatefulWidget {
  @override
  State<paginaprincipal> createState() => _paginaprincipalState();
}

class _paginaprincipalState extends State<paginaprincipal> {
  TextEditingController distancia = TextEditingController();
  TextEditingController preco = TextEditingController();
  TextEditingController consumo = TextEditingController();
  TextEditingController velocidad = TextEditingController();
  List<Map<String, String>> resultados = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: Icon(Icons.local_gas_station),
          title:Text("CALCULADORA DE VIAJES"),
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child:Column(
          children: [ Container(
            margin: EdgeInsets.all(20),
            decoration: BoxDecoration(color: const Color.fromARGB(255, 231, 228, 228),
            borderRadius: BorderRadius.circular(15),),
            padding: EdgeInsets.all(15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 30,),
                Text("Insira os dados da sua viagem"),
                SizedBox(height: 30,),
                txtfild(controller: distancia, texto: "Distancia (km)", textooculto: "Ej: 250"),
                SizedBox(height: 20,),
                txtfild(controller: preco, texto: "Precio combustible (R\$/L)", textooculto: "Ej: 6,79"),
                SizedBox(height: 20,),
                txtfild(controller: consumo, texto: "Consumo do Vehiculo (km/L)", textooculto: "Ej: 11,5"),
                SizedBox(height: 20,),
                txtfild(controller: velocidad, texto: "Velociadad media (km/H)", textooculto: "Ej: 90"),
                SizedBox(height: 20,),
              ]
            ),
          ),
          Column(
            children: [ Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: SizedBox(
                height: 50,
                child: boton(nome: "CALCULAR", acao:(){
                  setState(() { Metodosauxiliares.calculadora(context, resultados, distancia, preco, consumo, velocidad);});
                },),
              ),
            ),
            ...resultados.map((item) {
              return GestureDetector(
              onTap: () {setState(() {
                resultados.remove(item);});},
              child:
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.fromLTRB(20, 20, 20, 0),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color:  const Color.fromARGB(255, 231, 228, 228),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Resultados:"),
                      Row(
                        children: [
                          Icon(Icons.money, size: 20, color: Colors.green),
                          SizedBox(width: 5), // espacio entre icono y texto
                          Text("Costo del vieje: \$R${item["custo"]}"),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.lock_clock, size: 20, color: Colors.black),
                          SizedBox(width: 5), // espacio entre icono y texto
                          Text("Tiempo estimado de viaje: ${item["tiempo"]} horas"),
                        ],
                      ),
                    ],
                  ),
                )
              );
            }).toList(),
          ]
          ),
        ]
        ),
      ),
    );
  }
}