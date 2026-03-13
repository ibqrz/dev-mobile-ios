import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: PaginaNotificacao()));

//testes
class PaginaNotificacao extends StatefulWidget {
  @override
  _PaginaNotificacaoState createState() => _PaginaNotificacaoState();
}

class _PaginaNotificacaoState extends State<PaginaNotificacao> {
  bool _aceitaNotificacoes = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Desafio Flutter", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(200, 143, 72, 224),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  value: _aceitaNotificacoes,
                  onChanged: (bool? valor) {
                    setState(() {
                      _aceitaNotificacoes = valor ?? false;
                    });
                  },
                ),
                Text("Receber Notificações", style: TextStyle(fontSize: 18)),
              ],
            ),
            SizedBox(height: 20),

            Icon(
              _aceitaNotificacoes
                  ? Icons.notifications_active
                  : Icons.notifications_none,
              size: 100,
              color: _aceitaNotificacoes ? Colors.deepPurple : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
