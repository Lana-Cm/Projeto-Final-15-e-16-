import 'package:flutter/material.dart';

class CadastroAnimalView extends StatefulWidget {
  const CadastroAnimalView({Key? key}) : super(key: key);

  @override
  State<CadastroAnimalView> createState() => _CadastroAnimalViewState();
}

class _CadastroAnimalViewState extends State<CadastroAnimalView> {
  final _formKey = GlobalKey<FormState>();

  final _nomeController = TextEditingController();
  final _idadeController = TextEditingController();
  final _historiaController = TextEditingController();
  final _tutorController = TextEditingController();
  final _contatoController = TextEditingController();

  String _categoriaSelecionada = 'Cão';
  String _porteSelecionado = 'Médio';

  @override
  void dispose() {
    _nomeController.dispose();
    _idadeController.dispose();
    _historiaController.dispose();
    _tutorController.dispose();
    _contatoController.dispose();
    super.dispose();
  }

  void _salvarAnimal() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            '🎉 Animal cadastrado com sucesso! Enviado para aprovação.',
          ),
          backgroundColor: Colors.green[700],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      Navigator.pop(context);
    }
  }

  // Estilo padrão para os inputs ficarem modernos e limpos
  InputDecoration _buildInputDecoration({
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.grey[700], fontSize: 14),
      prefixIcon: Icon(icon, color: const Color(0xff1a365d)), // Azul do site
      filled: true,
      fillColor: Colors.grey[50],
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.orange, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Novo Cadastro',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: const Color(0xff1a365d), // Azul escuro chique do site
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 📸 Upload de Foto com Design Moderno (Container Arredondado)
              Center(
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Abrindo Câmera / Galeria...'),
                      ),
                    );
                  },
                  child: Container(
                    height: 140,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.orange[200]!, width: 2),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.cloud_upload_outlined,
                          size: 40,
                          color: Colors.orange[700],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Adicionar foto do animal',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.orange[800],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Formatos aceitos: JPG, PNG',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Seção 1: Dados do Pet
              Row(
                children: [
                  const Icon(Icons.pets, size: 20, color: Colors.orange),
                  const SizedBox(width: 8),
                  Text(
                    'SOBRE O PET',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange[800],
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const Divider(height: 20, thickness: 1),
              const SizedBox(height: 8),

              TextFormField(
                controller: _nomeController,
                decoration: _buildInputDecoration(
                  label: 'Nome do Animal',
                  icon: Icons.badge_outlined,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Insira o nome.'
                    : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _idadeController,
                decoration: _buildInputDecoration(
                  label: 'Idade Aproximada (Ex: 1 ano)',
                  icon: Icons.cake_outlined,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Insira a idade.'
                    : null,
              ),
              const SizedBox(height: 16),

              // Categoria e Porte lado a lado com estilo combinando
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _categoriaSelecionada,
                      decoration: _buildInputDecoration(
                        label: 'Categoria',
                        icon: Icons.category_outlined,
                      ),
                      items: ['Cão', 'Gato']
                          .map(
                            (tipo) => DropdownMenuItem(
                              value: tipo,
                              child: Text(tipo),
                            ),
                          )
                          .toList(),
                      onChanged: (val) =>
                          setState(() => _categoriaSelecionada = val!),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _porteSelecionado,
                      decoration: _buildInputDecoration(
                        label: 'Porte',
                        icon: Icons.straighten_outlined,
                      ),
                      items: ['Pequeno', 'Médio', 'Grande']
                          .map(
                            (porte) => DropdownMenuItem(
                              value: porte,
                              child: Text(porte),
                            ),
                          )
                          .toList(),
                      onChanged: (val) =>
                          setState(() => _porteSelecionado = val!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _historiaController,
                maxLines: 3,
                decoration: _buildInputDecoration(
                  label: 'História ou Motivo do Resgate',
                  icon: Icons.history_edu_outlined,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Conte a história.'
                    : null,
              ),
              const SizedBox(height: 32),

              // Seção 2: Contato
              Row(
                children: [
                  const Icon(
                    Icons.contact_phone_outlined,
                    size: 20,
                    color: Color(0xff1a365d),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'CONTATO DO RESPONSÁVEL',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff1a365d),
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const Divider(height: 20, thickness: 1),
              const SizedBox(height: 8),

              TextFormField(
                controller: _tutorController,
                decoration: _buildInputDecoration(
                  label: 'Nome do Protetor / Tutor',
                  icon: Icons.person_outline,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Insira o nome do tutor.'
                    : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _contatoController,
                keyboardType: TextInputType.phone,
                decoration: _buildInputDecoration(
                  label: 'WhatsApp / Telefone',
                  icon: Icons.phone_android_outlined,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Insira o telefone.'
                    : null,
              ),
              const SizedBox(height: 40),

              // 🚀 Botão Laranja Elegante (Copiando o estilo do "Quero Adotar")
              ElevatedButton(
                onPressed: _salvarAnimal,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xfff59e0b), // Laranja do site
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: const Text(
                  'Concluir Cadastro',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
