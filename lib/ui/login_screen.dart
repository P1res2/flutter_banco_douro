import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/ui/styles/colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset("assets/images/banner.png"),
          Align(
            alignment: Alignment.bottomLeft,
            child: Image.asset("assets/images/stars.png"),
          ),
          Padding(
            padding: const EdgeInsets.all(32),
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  SizedBox(height: 270), // ESPAÇAMENTO
                  Image.asset("assets/images/logo.png", width: 120),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 32), // ESPAÇAMENTO
                      const Text(
                        "Sistema de Gestão de Contas",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 32),
                      ),
                      SizedBox(height: 32), // ESPAÇAMENTO
                      TextFormField(
                        decoration: const InputDecoration(label: Text("E-mail")),
                      ),
                      SizedBox(height: 16), // ESPAÇAMENTO
                      TextFormField(
                        obscureText: true,
                        decoration: const InputDecoration(label: Text("Senha")),
                      ),
                      SizedBox(height: 32), // ESPAÇAMENTO
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, "home");
                        },
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            AppColor.orange,
                          ),
                        ),
                        child: const Text(
                          "Entrar",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
