# DevBurguer Flutter: Aplicação Híbrida com Persistência Local de Dados

## 1. Visão Geral do Projeto

O projeto **DevBurguer Flutter** é uma aplicação móvel desenvolvida em **Dart/Flutter** que visa a portabilidade de um projeto web existente (DevBurguer) para uma plataforma móvel, ao mesmo tempo em que implementa uma funcionalidade crucial de persistência de dados local, conforme exigido pelos requisitos acadêmicos.

A aplicação é estruturada em duas partes principais:
1.  **Visualização Híbrida:** O conteúdo original do website (arquivos HTML, CSS e JS) é empacotado como *assets* e renderizado dentro do aplicativo utilizando a biblioteca `flutter_html`, garantindo a manutenção da identidade visual e do conteúdo preexistente.
2.  **Persistência de Dados:** Foi implementado um módulo de gerenciamento de pedidos (CRUD - Criar, Ler, Atualizar, Deletar) que utiliza o **Hive**, um banco de dados NoSQL leve e rápido para Flutter, para armazenar os dados dos pedidos localmente no dispositivo.

## 2. Integrantes do Grupo

| Nome Completo | Registro Acadêmico (RA) |
| :--- | :--- |
| Bruno da Silva Santos | 2995788 |
| Luis Miguel da Silva | 2994319 |
| Vitor Yudi Augusto | 3224265 |
| Cleyton Braga Costa | 2995774 |
| Filipe da Cruz | 3003566 |

## 3. Requisitos Acadêmicos Atendidos

O projeto cumpre integralmente os requisitos estabelecidos para a avaliação:

| Requisito | Status | Detalhamento |
| :--- | :--- | :--- |
| **Tecnologia** | Atendido | Desenvolvido em **Dart/Flutter**. |
| **Uso de Banco de Dados Local** | Atendido | Implementação do **Hive** para persistência de dados dos pedidos (CRUD). |
| **Entrega de Informações** | Atendido | Nome e RA de todos os alunos fornecidos no `README.md` e `STUDENTS.txt`. |

## 4. Funcionalidades Implementadas

*   **Gerenciamento de Pedidos (CRUD):**
    *   Criação, visualização, edição e exclusão de pedidos.
    *   Persistência dos dados de pedidos (Cliente, Item, Preço) via Hive.
*   **Visualização do Website Original:**
    *   Acesso ao conteúdo HTML/CSS/JS original do projeto web através de uma seção dedicada no menu lateral.
    *   Os arquivos do website estão localizados em `assets/www/`.

## 5. Passo a Passo para Execução Local

Para executar o projeto em sua máquina, siga as instruções abaixo:

### Pré-requisitos

1.  **Instalação do Flutter:** Certifique-se de ter o Flutter SDK instalado e configurado corretamente.
    *   Verifique a instalação: `flutter doctor`
2.  **Dispositivo/Emulador:** Tenha um emulador Android/iOS ou um dispositivo físico conectado e pronto para rodar o aplicativo.

### Procedimento de Execução

1.  **Extração:** Extraia o conteúdo deste arquivo ZIP.
2.  **Navegação:** Abra o terminal e navegue até o diretório raiz do projeto (`DevBurguerFlutter`).
    ```bash
    cd DevBurguerFlutter
    ```
3.  **Instalação de Dependências:** Baixe as dependências do Dart/Flutter, incluindo Hive e flutter_html.
    ```bash
    flutter pub get
    ```
4.  **Execução:** Inicie a aplicação no dispositivo ou emulador conectado.
    ```bash
    flutter run
    ```
    *   O aplicativo será compilado e iniciado. Na primeira execução, o Hive inicializará o banco de dados local para armazenar os pedidos.

## 6. Estrutura do Projeto

| Caminho | Descrição |
| :--- | :--- |
| `lib/main.dart` | Ponto de entrada da aplicação e inicialização do Hive. |
| `lib/models/order.dart` | Modelo de dados do pedido e anotações para o Hive. |
| `lib/screens/home.dart` | Tela principal com a listagem de pedidos (utiliza `ValueListenableBuilder` do Hive). |
| `lib/screens/new_order.dart` | Tela para criação e edição de pedidos. |
| `lib/screens/web_viewer.dart` | Tela que renderiza o `index.html` original via `flutter_html`. |
| `assets/www/` | Diretório contendo todos os arquivos do projeto web original (HTML, CSS, JS). |
| `pubspec.yaml` | Arquivo de configuração de dependências (`hive`, `hive_flutter`, `flutter_html`). |
