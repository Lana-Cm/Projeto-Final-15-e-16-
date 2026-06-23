import 'package:flutter/material.dart';
import 'feed_animais_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xfff8fafc,
      ), // Fundo levemente acinzentado ultra moderno
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Barra Azul Superior Superior de Contactos (Fiel ao Site)
            Container(
              color: const Color(0xff1a365d), // Azul escuro oficial
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.phone, color: Colors.white, size: 14),
                      SizedBox(width: 6),
                      Text(
                        '(19) 99708-0388',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'Instagram',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 16),
                      Text(
                        'Facebook',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 2. Navbar Fictícia (Logótipo e Links de Menu)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Logótipo com fallback elegante
                  Image.network(
                    'https://www.viralatinhas.com/logo.png',
                    height: 55,
                    errorBuilder: (context, error, stackTrace) {
                      return Row(
                        children: [
                          const Icon(
                            Icons.pets,
                            color: Colors.orange,
                            size: 32,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Viralatinhas',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 20,
                              color: Colors.blue[900],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  // Links simulados (escondidos em telas muito pequenas)
                  const Row(
                    children: [
                      Text(
                        'Adoção',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xff1a365d),
                        ),
                      ),
                      SizedBox(width: 16),
                      Text(
                        'Sobre Nós',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),

            // 3. Bloco Central (O "Hero Card" do site)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 700),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 40,
                ),
                child: Column(
                  children: [
                    // Badge / Tag Superior Arredondada
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.orange[100]!),
                      ),
                      child: const Text(
                        'ASSOCIAÇÃO VIRALATINHAS DE SUMARÉ • DESDE 2002',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Título Principal com Gradiente Simulado em Texto
                    const Text(
                      'Ajudando a escrever',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        color: Color(0xff1e293b),
                        height: 1.1,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const Text(
                      'finais felizes.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        color: Color(0xfff59e0b), // Laranja vivo do site
                        height: 1.1,
                        letterSpacing: -0.5,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Texto Descritivo
                    Text(
                      'Atuamos na proteção e bem-estar de cães e gatos em Sumaré, focando no controle populacional e na promoção da adoção responsável.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey[600],
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 36),

                    // Botões de Ação Encorpados e Alinhados
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Botão "Quero Adotar" (Com Sombra e Ícone Animado)
                        Expanded(
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 200),
                            height: 54,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const FeedAnimaisView(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xfff59e0b),
                                foregroundColor: Colors.white,
                                elevation: 4,
                                shadowColor: const Color(
                                  0xfff59e0b,
                                ).withOpacity(0.4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Quero Adotar',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(Icons.arrow_forward_rounded, size: 16),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Botão "Como Ajudar" transparente com Borda Forte
                        Expanded(
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 200),
                            height: 54,
                            child: OutlinedButton(
                              onPressed: () {
                                // Ação futura para doações / Pix
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                  color: Color(0xff1a365d),
                                  width: 2,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: const Text(
                                'Como Ajudar 💛',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff1a365d),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
