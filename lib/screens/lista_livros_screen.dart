import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'formulario_livro_screen.dart';

class ListaLivrosScreen extends StatelessWidget {
  const ListaLivrosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diário de Livros Lidos'),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('livros').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final livros = snapshot.data!.docs;

          if (livros.isEmpty) {
            return const Center(child: Text('Nenhum livro cadastrado.'));
          }

          return ListView.builder(
            itemCount: livros.length,
            itemBuilder: (context, index) {
              final livro = livros[index];
              return ListTile(
                title: Text(livro['titulo']),
                subtitle: Text('${livro['autor']} - Nota: ${livro['nota']}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    FirebaseFirestore.instance
                        .collection('livros')
                        .doc(livro.id)
                        .delete();
                  },
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FormularioLivroScreen(libro: livro),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const FormularioLivroScreen(),
            ),
          );
        },
      ),
    );
  }
}
