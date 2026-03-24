import 'package:flutter/material.dart';
import 'package:todolist/models/tarefas.dart';

class AdicionarTarefaScreen extends StatelessWidget {
  AdicionarTarefaScreen({super.key});

  final _controller = TextEditingController();

  void adicionarTarefa(BuildContext context){
    final titulo = _controller.text;

    if(titulo.isEmpty) return;

    final novaTarefa = Tarefa(id: DateTime.now().millisecondsSinceEpoch, titulo: titulo);
    Navigator.pop(context, novaTarefa);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nova Tarefa"),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextFormField(
                controller: _controller,
                decoration: const InputDecoration(labelText: "Título da tarefa"),
              ),
              const SizedBox(height: 16,),
              ElevatedButton(
                  onPressed:() => adicionarTarefa(context),
                  child: const Text("Salvar")),
            ],
          )
      ),
    );
  }
}
