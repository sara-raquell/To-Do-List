import 'package:flutter/material.dart';
import 'package:todolist/models/tarefas.dart';
import 'package:todolist/screens/adicionar_tarefa_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Tarefa> _tarefas = [
    Tarefa(id: 1, titulo: "Estudar Flutter"),
    Tarefa(id: 2, titulo: "Fazer exercícios"),
    Tarefa(id: 3, titulo: "Ler um livro"),
  ];

  void _toggleTarefa(int id) {
   setState(() {
     for(var tarefa in _tarefas){
       if(tarefa.id == id){
         tarefa.concluida = !tarefa.concluida;
         break;
       }
     }
   });
  }

  void _removerTarefa(int id) {
    setState(() {
      for(var tarefa in _tarefas){
        if(tarefa.id == id){
          _tarefas.remove(tarefa);
          break;
        }
      }
    });
  }

  void _navegarParaAdicionar() async {
    final novaTarefa = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AdicionarTarefaScreen()),
    );
    if (novaTarefa != null){
      setState(() {
        _tarefas.add(novaTarefa);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Minhas Tarefas"),
      ),
      body: ListView.builder(
        itemCount: _tarefas.length,
        itemBuilder: (context, index) {
          final tarefa = _tarefas[index];
          return ListTile(
            title: Text(tarefa.titulo),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: tarefa.concluida,
                  onChanged: (_) => _toggleTarefa(tarefa.id),
                ),
                IconButton(
                    onPressed: () => _removerTarefa(tarefa.id),
                    icon: const Icon(Icons.delete, color: Colors.red))
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navegarParaAdicionar,
        child: const Icon(Icons.add),
      ),
    );
  }
}
