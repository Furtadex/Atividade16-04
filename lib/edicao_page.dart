import 'package:flutter/material.dart';
import 'produto.dart';

class EdicaoPage extends StatefulWidget {
  final Produto produto;

  EdicaoPage({required this.produto});

  @override
  State<EdicaoPage> createState() => _EdicaoPageState();
}

class _EdicaoPageState extends State<EdicaoPage> {
  late TextEditingController desc;
  late TextEditingController preco;
  late String categoria;

  final categorias = [
    "Eletrônicos",
    "Roupas",
    "Calçados",
    "Móveis",
    "Cosméticos",
  ];

  @override
  void initState() {
    super.initState();
    desc = TextEditingController(text: widget.produto.descricao);
    preco = TextEditingController(text: widget.produto.preco.toString());
    categoria = widget.produto.categoria;
  }

  void salvar() {
    final produto = Produto(
      descricao: desc.text,
      preco: double.tryParse(preco.text) ?? 0,
      categoria: categoria,
    );

    Navigator.pop(context, produto);
  }

  void excluir() {
    Navigator.pop(context, null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edição")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: desc,
              decoration: InputDecoration(labelText: "Descrição"),
            ),
            TextField(
              controller: preco,
              decoration: InputDecoration(labelText: "Preço"),
              keyboardType: TextInputType.number,
            ),
            DropdownButton<String>(
              value: categoria,
              isExpanded: true,
              items: categorias
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => categoria = v!),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: salvar, child: Text("Salvar")),
            ElevatedButton(
              onPressed: excluir,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text("Excluir"),
            ),
          ],
        ),
      ),
    );
  }
}
