import 'package:flutter/material.dart';
import 'package:nosso_primeiro_projeto/components/task.dart';
import 'package:nosso_primeiro_projeto/data/task_dao.dart';
import 'package:nosso_primeiro_projeto/data/task_inherited.dart';
import 'package:nosso_primeiro_projeto/screens/form_screen.dart';
//https://i.pinimg.com/474x/dc/14/a1/dc14a17595ece6d4525479afdfcfca56.jpg
//https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSWx5yL9WOXIZw3FCpmY0TKlt24ICDn6HcdYg&s
class InitialScreen extends StatefulWidget {
  const InitialScreen({Key? key}) : super(key: key);

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        actions: [
          IconButton(onPressed: (){setState(() {

          });}, icon: Icon(Icons.refresh))
        ],
        title: const Text('Tarefas diárias'),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 8, bottom: 70),
        child: FutureBuilder<List<Task>>(future:TaskDao().findAll(), builder: (context,snapshot){
          List<Task>? items = snapshot.data;
          switch (snapshot.connectionState){
            case ConnectionState.none:
              return Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    Text('Carregando')
                  ],
                ),
              );
              break;
            case ConnectionState.waiting:
              return Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    Text('Carregando')
                  ],
                ),
              );
              break;
            case ConnectionState.active:
              return Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    Text('Carregando')
                  ],
                ),
              );
              break;
            case ConnectionState.done:
              if(snapshot.hasData && items != null){
                if(items.isNotEmpty){
                  return  ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (BuildContext context, int index){
                      final Task tarefa = items[index];
                      return tarefa;
                    });
                }
                return Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 100,
                      ),
                      Text(
                        'Não há nenhuma tarefa!',
                        style: TextStyle(
                          fontSize: 25,
                        ),
                      )
                    ],
                  ),
                );
              }
              return Text('Erro ao carregar Tarefas');
              break;
          }
          return Text('Erro desconhecido');
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (contextNew) => FormScreen(
                taskContext: context,
              ),
            ),
          ).then((value) => setState(() {
            print('Recarregando a tela inicial');
          }));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
