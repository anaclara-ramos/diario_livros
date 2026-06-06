import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FormularioLivroScreen extends StatefulWidget {
  final DocumentSnapshot? libro;

  const FormularioLivroScreen({super.key, this.libro});

  @override
  State<FormularioLivroScreen> createState() => _FormularioLivroScreenState();
}

class _FormularioLivroScreenState extends State<FormularioLivroScreen> {
  final tituloController = TextEditingController();
  final autorController = TextEditingController();
  final generoController = TextEditingController();
  final notaController = TextEditingController();
  final comentariosController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.libro != null) {
      tituloController.text = widget.libro!['titulo'];
      autorController.text = widget.libro!['autor'];
      generoController.text = widget.libro!['genero'];
      notaController.text = widget.libro!['nota'].toString();
      comentariosController.text = widget.libro!['comentarios'];
    }
  }

  void salvar() {
    final dados = {
      'titulo': tituloController.text,
      'autor': autorController.text,
      'genero': generoController.text,
      'nota': notaController.text,
      'comentarios': comentariosController.text,
    };

    if (widget.libro == null) {
      FirebaseFirestore.instance.collection('livros').add(dados);
    } else {
      FirebaseFirestore.instance
          .collection('livros')
          .doc(widget.libro!.id)
          .update(dados);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.libro == null ? 'Novo Livro' : 'Editar Livro'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: tituloController,
                decoration: const InputDecoration(labelText: 'Título'),
              ),
              TextField(
                controller: autorController,
                decoration: const InputDecoration(labelText: 'Autor'),
              ),
              TextField(
                controller: generoController,
                decoration: const InputDecoration(labelText: 'Gênero'),
              ),
              TextField(
                controller: notaController,
                decoration: const InputDecoration(labelText: 'Nota'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: comentariosController,
                decoration: const InputDecoration(labelText: 'Comentários'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: salvar,
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
