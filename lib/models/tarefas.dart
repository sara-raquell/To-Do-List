import 'package:flutter/material.dart';

class Tarefa {
  final int id;
  String titulo;
  bool concluida;

  Tarefa({
    required this.id,
    required this.titulo,
    this.concluida = false,
  });
}