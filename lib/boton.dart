import 'package:flutter/material.dart';

class boton extends StatefulWidget {
  final String nome;
  final Function() acao;

  const boton({
    super.key,
    required this.nome,
    required this.acao
  });

  @override
  State<boton> createState() => _botonState();
}

class _botonState extends State<boton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child:ElevatedButton(
        onPressed: () {setState(() {widget.acao();});},
        style: ButtonStyle(
          backgroundColor: MaterialStatePropertyAll(Colors.red),
          foregroundColor: MaterialStatePropertyAll(Colors.white),
          shape: MaterialStatePropertyAll(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),),),
          ),
        child: Text(widget.nome),
      ),
    );
  }
}