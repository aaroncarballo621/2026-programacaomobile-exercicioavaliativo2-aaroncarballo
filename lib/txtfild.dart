import 'package:flutter/material.dart';

class txtfild extends StatelessWidget {
  final TextEditingController controller;
  final String texto;
  final String textooculto;

  const txtfild({
    super.key,
    required this.controller,
    required this.texto,
    required this.textooculto,
    });

  @override
  Widget build(BuildContext context) {
    return  TextField(
      controller: controller,
      style: TextStyle(color: Colors.black),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: texto,
        hintText: textooculto,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15))
        ),
      )
    );
  }
}