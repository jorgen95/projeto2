import 'package:flutter/material.dart';

// widget com gerenciamento de estado para a listagem e controle de tarefas
class ToDoListPage extends StatefulWidget {
  final DateTime
  selectedDate; // recebe a data selecionada vinda da tela do calendário

  // construtor da tela que requere a escolha da data obrigatória (data selecionada)
  const ToDoListPage({super.key, required this.selectedDate});

  @override
  _ToDoListPageState createState() => _ToDoListPageState();
}

// classe que gerencia os estados e os métodos da lista de tarefas
class _ToDoListPageState extends State<ToDoListPage> {
  // lista que vai guardar todas as tarefas adicionadas na memória local
  List<Tarefa> tarefas = [];

  // função para pegar e organizar as tarefas de acordo com a regra (A a Z)
  List<Tarefa> obterTarefasOrdenadas() {
    // separa a tarefa pendente da que já foi concluída
    List<Tarefa> pendentes = tarefas.where((t) => !t.foiConcluida).toList();
    List<Tarefa> concluidas = tarefas.where((t) => t.foiConcluida).toList();

    // organiza cada um dos blocos por ordem alfabética (A a Z)
    pendentes.sort(
      (a, b) => a.nome.toLowerCase().compareTo(b.nome.toLowerCase()),
    );
    concluidas.sort(
      (a, b) => a.nome.toLowerCase().compareTo(b.nome.toLowerCase()),
    );

    // junta tudo colocando as pendentes primeiro na exibição da tela
    return [...pendentes, ...concluidas];
  }

  @override
  Widget build(BuildContext context) {
    // pega a lista já devidamente tratada, separada e ordenada por ordem alfabética
    List<Tarefa> listaOrdenada = obterTarefasOrdenadas();

    return Scaffold(
      backgroundColor: const Color.fromARGB(
        255,
        0,
        0,
        0,
      ), // define a cor de fundo do aplicativo
      appBar: AppBar(
        title: Text(
          'Lista de Tarefas - ${widget.selectedDate.day}/${widget.selectedDate.month}/${widget.selectedDate.year}',
          style: const TextStyle(
            color: Color.fromARGB(255, 0, 0, 0),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 255, 170),
        centerTitle: true, // centraliza o texto na barra do topo
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 0, 0, 0),
        ), // coloca a cor dos botões da barra
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // área de cabeçalho com a identificação do estudante solicitada pelo professor
          Padding(
            padding: const EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              top: 16.0,
              bottom: 8.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceBetween, // afasta o nome do RA nas pontas da linha
              children: [
                const Text(
                  'Bem-vindo, Jorge!',
                  style: TextStyle(
                    color: Color.fromARGB(255, 0, 255, 170),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'RA: 11904511',
                  style: TextStyle(
                    color: Color.fromARGB(255, 0, 255, 170),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // linha divisória sutil para melhor organização visual do layout
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Divider(
              color: const Color.fromARGB(255, 66, 66, 66),
              thickness: 1,
            ),
          ),

          // constrói a listagem de forma dinâmica na tela do dispositivo
          Expanded(
            child: listaOrdenada.isEmpty
                ? const Center(
                    // mensagem exibida se o usuário não tiver inserido dados
                    child: Text(
                      'Nenhuma tarefa para este dia.',
                      style: TextStyle(
                        color: Color.fromARGB(138, 255, 255, 255),
                        fontSize: 20,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: listaOrdenada
                        .length, // define o tamanho total da lista na tela
                    itemBuilder: (context, index) {
                      final tarefaAtual = listaOrdenada[index];

                      // acha o índice real dentro da lista original para podermos mexer nela corretamente
                      final indiceOriginal = tarefas.indexOf(tarefaAtual);

                      return Card(
                        color: const Color.fromARGB(
                          255,
                          33,
                          33,
                          33,
                        ), // cor para destacar a caixa de diálogo (pop-up)
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            12,
                          ), // arredonda as bordas da caixa de diálogo (pop-up)
                        ),
                        child: ListTile(
                          // clique alterna entre concluída ou pendente mudando o ícone do botão
                          leading: IconButton(
                            icon: Icon(
                              tarefaAtual.foiConcluida
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: const Color.fromARGB(255, 0, 255, 170),
                              size: 28,
                            ),
                            onPressed: () {
                              _alternarStatusTarefa(
                                indiceOriginal,
                              ); // altera o estado ao clicar
                            },
                          ),
                          title: Text(
                            tarefaAtual.nome,
                            style: TextStyle(
                              // se a tarefa for concluída, aplica a cor vermelha, se não, fica branco
                              color: tarefaAtual.foiConcluida
                                  ? const Color.fromARGB(255, 255, 0, 0)
                                  : const Color.fromARGB(255, 255, 255, 255),
                              fontSize: 18,
                              // risca o texto se a tarefa já estiver concluída
                              decoration: tarefaAtual.foiConcluida
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              decorationColor: tarefaAtual.foiConcluida
                                  ? const Color.fromARGB(255, 255, 0, 0)
                                  : const Color.fromARGB(0, 0, 0, 0),
                            ),
                          ),
                          // lixeira vermelha na lateral direita para remover a tarefa da lista
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Color.fromARGB(255, 255, 0, 0),
                            ),
                            onPressed: () {
                              _removerTarefa(
                                indiceOriginal,
                              ); // remove o item individual ao clicar
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // rodapé com a organização dos botões de ação estruturados horizontalmente
          Padding(
            padding: const EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              bottom: 24.0,
              top: 12.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // faz o botão se ajustar proporcionalmente à metade da largura da tela
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 0, 255, 170),
                      foregroundColor: const Color.fromARGB(255, 0, 0, 0),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      _caixaAdicionarTarefa(
                        context,
                      ); // abre a janela pop-up de inserção
                    },
                    child: const Text(
                      'Adicionar Tarefa',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  width: 12,
                ), // adiciona um espaçamento fixo horizontal entre os botões
                // garante que ambos os botões dividam o espaço igualmente na linha inferior
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(
                        199,
                        255,
                        0,
                        0,
                      ), // cor vermelha para alerta
                      foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      _caixaLimparTudo(
                        context,
                      ); // abre o pop-up de confirmação de exclusão total
                    },
                    child: const Text(
                      'Remover Todas',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // pop-up para digitação e inclusão de uma nova tarefa
  void _caixaAdicionarTarefa(BuildContext context) {
    String nomeNovaTarefa =
        ''; // guarda o texto inserido temporariamente na caixa
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color.fromARGB(255, 33, 33, 33),
          title: const Text(
            'Nova Tarefa',
            style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
          ),
          content: TextField(
            autofocus:
                true, // já abre o pop-up mostrando o teclado automático para o usuário
            style: const TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
            decoration: const InputDecoration(
              hintText: 'Digite o nome da tarefa...',
              hintStyle: TextStyle(color: Color.fromARGB(77, 255, 255, 255)),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromARGB(255, 0, 255, 170)),
              ),
            ),
            onChanged: (valor) {
              nomeNovaTarefa =
                  valor; // atualiza o texto conforme a digitação ocorre
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                ); // fecha o pop-up sem realizar nenhuma ação
              },
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            TextButton(
              onPressed: () {
                // remove espaços em branco inúteis antes de salvar e confere se não está vazio
                if (nomeNovaTarefa.trim().isNotEmpty) {
                  setState(() {
                    tarefas.add(
                      Tarefa(nomeNovaTarefa.trim(), false),
                    ); // inclui a nova tarefa como pendente
                  });
                }
                Navigator.pop(context); // fecha a janela do pop-up
              },
              child: const Text(
                'Adicionar',
                style: TextStyle(color: Color.fromARGB(255, 0, 255, 170)),
              ),
            ),
          ],
        );
      },
    );
  }

  // caixa de confirmação em pop-up antes de apagar todas as tarefas de uma vez
  void _caixaLimparTudo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color.fromARGB(255, 33, 33, 33),
          title: const Text(
            'Limpar Tudo',
            style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
          ),
          content: const Text(
            'Tem certeza de que deseja remover todas as tarefas?',
            style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                ); // fecha a caixa de alerta sem apagar nada
              },
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  tarefas
                      .clear(); // limpa a lista inteira apagando todos os registros
                });
                Navigator.pop(context); // fecha a caixinha de aviso
              },
              child: const Text(
                'Remover',
                style: TextStyle(color: Color.fromARGB(255, 255, 0, 0)),
              ),
            ),
          ],
        );
      },
    );
  }

  // muda o estado da tarefa de concluído para não concluído e vice-versa
  void _alternarStatusTarefa(int index) {
    setState(() {
      tarefas[index].foiConcluida =
          !tarefas[index].foiConcluida; // inverte o estado lógico booleano
    });
  }

  // deleta apenas uma única tarefa específica com base na sua posição
  void _removerTarefa(int index) {
    setState(() {
      tarefas.removeAt(index); // apaga o item da lista mapeado pelo índice real
    });
  }
}

// modelo da estrutura de dados para definição dos objetos de tarefa
class Tarefa {
  String nome; // guarda o título/nome descritivo da tarefa
  bool
  foiConcluida; // armazena se o status é concluído (true) ou pendente (false)

  // construtor da classe associando as informações informadas aos atributos internos
  Tarefa(String nomeInformado, bool statusInformado)
    : nome = nomeInformado,
      foiConcluida = statusInformado;
}
