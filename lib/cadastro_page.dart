import 'package:flutter/material.dart';
import 'produto.dart';

class CadastroPage extends StatefulWidget {
  @override
  _CadastroPageState createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final desc = TextEditingController();
  final preco = TextEditingController();

  String categoria = "Eletrônicos";

  final categorias = [
    "Eletrônicos",
    "Roupas",
    "Calçados",
    "Móveis",
    "Cosméticos",
  ];

  void salvar() {
    final produto = Produto(
      descricao: desc.text,
      preco: double.tryParse(preco.text) ?? 0,
      categoria: categoria,
    );

    Navigator.pop(context, produto);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cadastro")),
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
          ],
        ),
      ),
    );
  }
}
