import 'package:flutter/material.dart';
import 'CalendarPage.dart';

// armazena o que o usuário digita nos campos de entrada
String campoEmail = "";
String campoSenha = "";

// serve para controlar se mostra a tela de login ou a tela de cadastro
bool telaDeCadastro = false;

// define o widget com gerenciamento de estado para a tela de login
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

// classe que cuida da construção visual e das funções da tela
class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color.fromARGB(255, 0, 0, 0),
        child: SizedBox(
          width: double
              .infinity, // faz o container ocupar toda a largura disponível
          height: double
              .infinity, // faz o container ocupar toda a altura disponível
          child: Padding(
            padding: const EdgeInsets.all(
              24.0,
            ), // espaçamento igual em todas as bordas internas
            child: Column(
              mainAxisAlignment: MainAxisAlignment
                  .center, // centraliza os elementos na vertical
              crossAxisAlignment: CrossAxisAlignment
                  .stretch, // estica os elementos na horizontal
              children: [
                // ícone decorativo do topo
                const Icon(
                  Icons.assignment_turned_in_rounded,
                  size: 100,
                  color: Color.fromARGB(255, 0, 255, 170),
                ),
                const SizedBox(
                  height: 20,
                ), // dá um espaço fixo entre o ícone e o título
                // título que se altera sozinho se for para a tela de criar conta
                Text(
                  telaDeCadastro ? "Criar Conta" : "Seja Bem-Vindo",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 0, 255, 170),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 50,
                ), // dá um espaçamento maior antes das entradas de dados
                // entrada do e-mail
                TextField(
                  onChanged: (text) {
                    campoEmail =
                        text; // atualiza a variável global a cada letra digitada
                  },
                  keyboardType: TextInputType
                      .emailAddress, // muda o teclado do celular para o modo e-mail
                  style: const TextStyle(
                    color: Color.fromARGB(221, 0, 0, 0),
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color.fromARGB(255, 255, 255, 255),
                    labelText: 'E-mail',
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                    prefixIcon: const Icon(
                      Icons.email,
                      size: 28,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                      borderSide: BorderSide
                          .none, // remove a linha ao redor da caixa de texto
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // entrada da senha
                TextField(
                  onChanged: (text) {
                    campoSenha = text; // atualiza a variável global de senha
                  },
                  obscureText:
                      true, // esconde os caracteres digitados por segurança
                  style: const TextStyle(
                    color: Color.fromARGB(221, 0, 0, 0),
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color.fromARGB(255, 255, 255, 255),
                    labelText: 'Senha',
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                    prefixIcon: const Icon(
                      Icons.lock,
                      size: 28,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // botão que faz a checagem dos dados e muda de tela
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 0, 255, 170),
                    foregroundColor: const Color.fromARGB(255, 0, 0, 0),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    elevation: 4, // cria uma sombra discreta embaixo do botão
                  ),
                  child: Text(
                    telaDeCadastro ? 'Cadastrar' : 'Entrar',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    if (telaDeCadastro) {
                      // aviso no terminal que deu certo o cadastro
                      print('Usuário registrado com sucesso!');
                      setState(() {
                        telaDeCadastro =
                            false; // volta para o layout de login normal
                      });
                    } else {
                      // confere se o e-mail e a senha estão corretos para liberar o acesso
                      if (campoEmail == 'j.neto995@edu.uniube.br' &&
                          campoSenha == '0123') {
                        print('Acesso correto');

                        // navega para a tela do calendário
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CalendarPage(),
                          ),
                        );
                      } else {
                        print('Login e senha incorretos');
                      }
                    }
                  },
                ),
                const SizedBox(height: 20),

                // texto clicável para alternar o modo da tela
                TextButton(
                  onPressed: () {
                    setState(() {
                      telaDeCadastro =
                          !telaDeCadastro; // inverte o valor booleano
                    });
                  },
                  child: Text(
                    telaDeCadastro
                        ? 'Já tem uma conta? Conecte-se'
                        : 'Não tem conta? Cadastre-se',
                    style: const TextStyle(
                      color: Color.fromARGB(255, 0, 255, 170),
                      fontSize: 14,
                      decoration: TextDecoration
                          .underline, // adiciona um risco sublinhado no texto
                    ),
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
