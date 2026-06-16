import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'login.dart';

// função principal que roda o aplicativo ao iniciar
void main() {
  runApp(const MeuAplicativo());
}

// classe principal do app que configura as definições globais
class MeuAplicativo extends StatelessWidget {
  const MeuAplicativo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerenciador de Tarefas',
      debugShowCheckedModeBanner:
          false, // remove a barra de debug do canto da tela
      // foi configurado o idioma para o calendario funcionar em portugues
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale(
          'pt',
          'BR',
        ), // define o local padrão do idioma para português brasileiro
      ],

      // define a tela de login como a primeira que vai abrir
      home: LoginPage(),
    );
  }
}
