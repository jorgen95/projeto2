# Gerenciador de Tarefas Diárias com Calendário

Este projeto consiste em um aplicativo de gerenciamento de tarefas diárias totalmente integrado a um calendário dinâmico, desenvolvido utilizando o framework Flutter e a linguagem Dart. O sistema conta com uma interface em modo escuro e destaques interativos em verde e vermelho.

O projeto contém:
- **Tela de Login:** Interface inicial para controle de acesso ao sistema.
- **Calendário Mensal Interativo:** Tela para navegação entre os meses e seleção de datas específicas em português (pt_BR).
- **Lista de Tarefas Customizada:** Listagem dinâmica que separa tarefas pendentes das concluídas, organizando-as automaticamente de A a Z.
- **Fidelidade de Dados:** Cabeçalho personalizado contendo a identificação do usuário.

## Estrutura de Arquivos (.dart)

O código está organizado nos seguintes arquivos principais localizados na pasta `lib`:

- `main.dart` — Ponto de partida do sistema e configurações globais de idioma.
- `login.dart` — Tela de identificação e controle de acesso.
- `CalendarPage.dart` — Visualização do mapa de datas e eventos do calendário.
- `toDoListPage.dart` — Listagem inteligente, filtros de ordenação e ações das tarefas.
