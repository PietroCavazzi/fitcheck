import 'package:flutter/material.dart';

import 'package:projeto_final/model/database_helper.dart';
import 'package:projeto_final/model/usuario.dart';

import 'homepage.dart';

class LoginPage extends StatefulWidget {

  const LoginPage({
    super.key,
  });

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController senhaController =
      TextEditingController();

  @override
  void dispose() {

    emailController.dispose();
    senhaController.dispose();

    super.dispose();
  }

  Future<void> criarConta() async {

    if (
      emailController.text.isEmpty ||
      senhaController.text.isEmpty
    ) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Preencha todos os campos",
          ),
        ),
      );

      return;
    }

    try {

      Usuario usuario = Usuario(
        email: emailController.text.trim(),
        senha: senhaController.text.trim(),
      );

      await DatabaseHelper.instance
          .cadastrarUsuario(usuario);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Conta criada com sucesso",
          ),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Email já cadastrado",
          ),
        ),
      );
    }
  }

  Future<void> fazerLogin() async {

    Usuario? usuario =
        await DatabaseHelper.instance.login(
          emailController.text.trim(),
          senhaController.text.trim(),
        );

    if (usuario != null) {

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder: (context) =>
              const MyHomePage(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Email ou senha incorretos",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color.fromARGB(
            255,
            245,
            245,
            245,
          ),

      body: Center(

        child: SingleChildScrollView(

          child: Padding(

            padding: const EdgeInsets.all(25),

            child: Column(

              mainAxisAlignment:
                  MainAxisAlignment.center,

              crossAxisAlignment:
                  CrossAxisAlignment.stretch,

              children: [

                const Center(
                  child: Icon(
                    Icons.fitness_center,
                    size: 120,
                    color: Color.fromARGB(
                      255,
                      200,
                      0,
                      0,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "FitCheck",

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(
                      255,
                      126,
                      57,
                      52,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                TextField(

                  controller: emailController,

                  keyboardType:
                      TextInputType.emailAddress,

                  decoration: InputDecoration(

                    labelText: "Email",

                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),

                    prefixIcon:
                        const Icon(Icons.email),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(

                  controller: senhaController,

                  obscureText: true,

                  decoration: InputDecoration(

                    labelText: "Senha",

                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),

                    prefixIcon:
                        const Icon(Icons.lock),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(

                  height: 55,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(

                      backgroundColor:
                          const Color.fromARGB(
                            255,
                            126,
                            57,
                            52,
                          ),

                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(12),
                      ),
                    ),

                    onPressed: fazerLogin,

                    child: const Text(

                      "Entrar",

                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                TextButton(

                  onPressed: criarConta,

                  child: const Text(
                    "Criar Conta",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}