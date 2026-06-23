import 'package:flutter/material.dart';
import '../models/animal.dart';
import '../widgets/animal_card.dart';
import 'cadastro_animal_view.dart'; // Import da tela de cadastro que criamos

class FeedAnimaisView extends StatefulWidget {
  const FeedAnimaisView({Key? key}) : super(key: key);

  @override
  State<FeedAnimaisView> createState() => _FeedAnimaisViewState();
}

class _FeedAnimaisViewState extends State<FeedAnimaisView> {
  // Lista de dados fictícios (Mock) até você conectar com a API REST
  final List<Animal> todosAnimais = [
    Animal(
      id: '1',
      nome: 'Pipoca',
      tipo: 'Cão',
      idade: '1 ano',
      porte: 'Médio',
      imagemUrl: 'https://images.unsplash.com/photo-1543466835-00a7907e9de1',
      historia: 'Resgatado faminto em Sumaré. Muito dócil e brincalhão.',
    ),
    Animal(
      id: '2',
      nome: 'Mingau',
      tipo: 'Gato',
      idade: '6 meses',
      porte: 'Pequeno',
      imagemUrl: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba',
      historia: 'Encontrado em uma caixa de papelão. Adora um cafuné.',
    ),
  ];

  String filtroSelecionado = 'Todos';

  @override
  Widget build(BuildContext context) {
    // Filtragem dinâmica da lista
    final animaisFiltrados = todosAnimais.where((animal) {
      if (filtroSelecionado == 'Todos') return true;
      return animal.tipo == filtroSelecionado;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Viralatinhas - Adote'),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        key: UniqueKey(),
        child: Column(
          children: [
            // Filtros Rápidos (Aula 03 - Interatividade)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['Todos', 'Cão', 'Gato'].map((tipo) {
                final bool isSelected = filtroSelecionado == tipo;
                return ChoiceChip(
                  label: Text(tipo),
                  selected: isSelected,
                  selectedColor: Colors.orange[700],
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                  onSelected: (bool selected) {
                    setState(() {
                      filtroSelecionado = tipo;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            // Lista Dinâmica de Animais (Aula 04)
            Expanded(
              child: animaisFiltrados.isEmpty
                  ? const Center(child: Text('Nenhum animal nesta categoria.'))
                  : ListView.builder(
                      itemCount: animaisFiltrados.length,
                      itemBuilder: (context, index) {
                        return AnimalCard(animal: animaisFiltrados[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
      // Botão Flutuante para Cadastrar Novo Animal (Aulas 05 e 10)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CadastroAnimalView()),
          );
        },
        backgroundColor: Colors.orange[700],
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
