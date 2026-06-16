import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'toDoListPage.dart';

// define o widget com gerenciamento de estado para a tela do calendário
class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  _CalendarPageState createState() => _CalendarPageState();
}

// classe que gerencia o estado e as interações do calendário
class _CalendarPageState extends State<CalendarPage> {
  // configurações iniciais do calendário
  CalendarFormat formatoDoCalendario =
      CalendarFormat.month; // define a visualização por mês
  DateTime diaFocado = DateTime.now(); // guarda o dia atual do sistema
  DateTime? diaSelecionado; // armazena o dia que o usuário clicou

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      appBar: AppBar(
        title: const Text(
          'Meu Calendário',
          style: TextStyle(
            color: Color.fromARGB(255, 0, 0, 0),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 255, 170),
        centerTitle: true, // centraliza o título na barra
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 0, 0, 0),
        ), // muda a cor dos ícones da barra
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ), // adiciona um espaçamento antes de começar o calendário
            // widget do calendário configurado com as cores do tema
            TableCalendar(
              firstDay: DateTime.utc(
                2020,
                1,
                1,
              ), // define a data limite do passado no calendário
              lastDay: DateTime.utc(
                2030,
                12,
                31,
              ), // define a data limite do futuro no calendário
              focusedDay: diaFocado, // aponta qual é o dia em foco no momento
              calendarFormat:
                  formatoDoCalendario, // aplica o formato de exibição mensal
              // traduzindo os textos dos dias e meses para português brasileiro
              locale: 'pt_BR',

              // estilo visual do calendário corrigido para as versões novas
              calendarStyle: const CalendarStyle(
                defaultTextStyle: TextStyle(
                  color: Color.fromARGB(255, 255, 255, 255),
                ), // define a cor dos dias
                weekendTextStyle: TextStyle(
                  color: Color.fromARGB(
                    255,
                    0,
                    255,
                    170,
                  ), // destaca os dias dos fins de semana
                ),
                todayDecoration: BoxDecoration(
                  color: Color.fromARGB(
                    61,
                    255,
                    255,
                    255,
                  ), // cria uma marcação cinza transparente no dia atual
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Color.fromARGB(
                    255,
                    0,
                    255,
                    170,
                  ), // pinta o círculo do dia selecionado
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: TextStyle(
                  color: Color.fromARGB(
                    255,
                    0,
                    0,
                    0,
                  ), // deixa o número do dia selecionado
                  fontWeight: FontWeight.bold,
                ),
              ),

              // estilo do cabeçalho (mês e ano)
              headerStyle: const HeaderStyle(
                formatButtonVisible:
                    false, // esconde o botão de mudar formato (semana/mês)
                titleCentered: true, // centraliza o nome do mês e ano
                titleTextStyle: TextStyle(
                  color: Color.fromARGB(
                    255,
                    0,
                    255,
                    170,
                  ), // cor do texto do mês atual
                  fontSize: 20,
                ),
                leftChevronIcon: Icon(
                  Icons.chevron_left,
                  color: Color.fromARGB(
                    255,
                    0,
                    255,
                    170,
                  ), // cor da seta de voltar o mês
                ),
                rightChevronIcon: Icon(
                  Icons.chevron_right,
                  color: Color.fromARGB(
                    255,
                    0,
                    255,
                    170,
                  ), // cor da seta de avançar o mês
                ),
              ),

              // lógica para identificar se o dia renderizado é o dia selecionado
              selectedDayPredicate: (day) {
                return isSameDay(
                  diaSelecionado,
                  day,
                ); // compara os dias para manter o círculo no lugar certo
              },

              // ação executada quando o usuário clica em uma data
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  diaSelecionado =
                      selectedDay; // atualiza o dia que foi clicado
                  diaFocado =
                      focusedDay; // move o foco do calendário para o dia clicado
                });

                // navega para a tela de tarefas passando a data que foi clicada
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ToDoListPage(selectedDate: selectedDay),
                  ),
                );
              },

              // atualiza o dia focado automaticamente se o usuário passar o mês para o lado
              onPageChanged: (focusedDay) {
                diaFocado =
                    focusedDay; // sincroniza o foco com a troca de página do mês
              },
            ),
          ],
        ),
      ),
    );
  }
}
