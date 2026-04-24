import 'package:flutter/material.dart';
import 'produto.dart';
import 'cadastro_page.dart';
import 'edicao_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ListaPage());
  }
}

class ListaPage extends StatefulWidget {
  @override
  _ListaPageState createState() => _ListaPageState();
}

class _ListaPageState extends State<ListaPage> {
  List<Produto> produtos = [];

  Future<void> abrirCadastro() async {
    final Produto? novo = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CadastroPage()),
    );

    if (novo != null) {
      setState(() => produtos.add(novo));
    }
  }

  Future<void> abrirEdicao(int index) async {
    final Produto? editado = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EdicaoPage(produto: produtos[index])),
    );

    if (editado != null) {
      setState(() => produtos[index] = editado);
    }
  }

  void excluir(int index) {
    setState(() => produtos.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Produtos")),
      body: produtos.isEmpty
          ? Center(child: Text("Nenhum produto cadastrado"))
          : ListView.builder(
              itemCount: produtos.length,
              itemBuilder: (_, i) {
                final p = produtos[i];
                return ListTile(
                  title: Text(p.descricao),
                  subtitle: Text("R\$ ${p.preco} - ${p.categoria}"),
                  onTap: () => abrirEdicao(i),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => excluir(i),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: abrirCadastro,
        child: Icon(Icons.add),
      ),
    );
  }
}
