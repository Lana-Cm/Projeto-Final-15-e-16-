import 'package:flutter/material.dart';
import '../models/animal.dart';
import '../views/detalhe_animal_view.dart';

class AnimalCard extends StatelessWidget {
  final Animal animal;

  const AnimalCard({Key? key, required this.animal}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Usamos o InkWell para dar o efeito visual de "toque" ao clicar no card
    return InkWell(
      onTap: () {
        // Aula de Navegação: Empilha a tela de detalhes passando o objeto do animal atual
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetalheAnimalView(animal: animal),
          ),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        margin: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagem do pet com as bordas arredondadas apenas no topo
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
              ),
              child: Image.network(
                animal.imagemUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                // Fallback caso a internet falhe ou o link quebre
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Icon(Icons.pets, size: 50, color: Colors.grey),
                  );
                },
              ),
            ),

            // Informações em texto do animal
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment
                        .spaceBetween, // Alinha nome na esquerda e tag na direita
                    children: [
                      Text(
                        animal.nome,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Chip(
                        label: Text(animal.tipo), // Corrigido para minúsculo
                        backgroundColor: animal.tipo == 'Cão'
                            ? Colors.orange[100]
                            : Colors.blue[100],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${animal.idade} • Porte ${animal.porte}",
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
