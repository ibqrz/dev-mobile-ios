import 'package:flutter/material.dart';

void main() => runApp(
  MaterialApp(debugShowCheckedModeBanner: false, home: PaginaPrincipal()),
);

class PaginaPrincipal extends StatefulWidget {
  @override
  _PaginaPrincipalState createState() => _PaginaPrincipalState();
}

class _PaginaPrincipalState extends State<PaginaPrincipal> {
  String nome = "";

  @override
  Widget build(BuildContext context) {
    const corRoxa = Color.fromARGB(255, 103, 58, 183);

    return Scaffold(
      // Fundo da tela roxo
      backgroundColor: const Color.fromARGB(255, 226, 220, 236),

      appBar: AppBar(
        title: const Text(
          'Desafio Flutter',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(200, 143, 72, 224),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                onChanged: (valor) => setState(() => nome = valor),
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  hintText: "Nome de usuário",
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 15,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: corRoxa, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: corRoxa, width: 2.5),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              nome.isEmpty ? "Bem-vindo(a)!" : "Bem-vindo(a), $nome!",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 0, 0, 0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
