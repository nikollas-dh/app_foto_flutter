import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MainApp());
}
 final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PerfilPage(),
    );
  }
}

class PerfilPage extends StatefulWidget {
  const PerfilPage({super.key});

  @override
  State<PerfilPage> createState() => _PerfilPageState();
}

class _PerfilPageState extends State<PerfilPage> {
  final ImagePicker picker = ImagePicker();
  File? fotoPerfil;

  Future<void> escolherDaGaleria() async {
    final XFile? imagem = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (imagem != null) {
      setState(() {
        fotoPerfil = File(imagem.path);
      });
    }
  }


Future<void> tirarFoto()async{
final XFile? imagem = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (imagem != null) {
      setState(() {
        fotoPerfil = File(imagem.path);
      });
    }
}

void mostrarOpcoesFoto(){
  showModalBottomSheet(
    context: context,
    builder: (context){
      return SafeArea(
        child: Wrap(
         children: [
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Tirar Foto'),
            onTap: () => {
              Navigator.pop(context),
              tirarFoto()
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text(' Abrir Galeria'),
            onTap: () => {
              Navigator.pop(context),
              escolherDaGaleria()
            },
          )
         ],
        ),);
    });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Perfil'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage:
                  fotoPerfil != null ? FileImage(fotoPerfil!) : null,
              child: fotoPerfil == null
                  ? const Icon(
                      Icons.person,
                      size: 70,
                    )
                  : null,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'nome',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person)
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'nome',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email)
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              onPressed: mostrarOpcoesFoto,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Alterar foto'),
            ),
          ],
        ),
      ),
    );
  }
}