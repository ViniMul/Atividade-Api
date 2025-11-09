// Importa a exceção personalizada usada para tratar erros específicos da API.
import 'package:atividade_api/app/data/http/exceptions.dart';

// Importa o modelo de produto, que representa os dados vindos da API.
import 'package:atividade_api/app/data/models/produto_model.dart';

// Importa o repositório, responsável por buscar os produtos da API.
import 'package:atividade_api/app/data/repositories/produto_repository.dart';

// Importa o pacote Flutter, pois usaremos o ValueNotifier para controle de estado.
import 'package:flutter/cupertino.dart';


// Responsável por gerenciar o estado da tela (UI) e controlar o fluxo de dados.
// Essa classe conecta o repositório (fonte de dados) à interface do usuário.
class ProdutoStore {
  
  // Repositório que será usado para buscar os produtos.
  final IProdutoReposity repository;



  // Indica se os dados estão sendo carregados.
  // Quando 'true', a tela pode exibir um indicador de carregamento (loading spinner).
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);

  // Armazena a lista atual de produtos vindos da API.
  // A UI pode escutar essa variável e atualizar automaticamente quando mudar.
  final ValueNotifier<List<ProdutoModel>> state =  
      ValueNotifier<List<ProdutoModel>>([]);

  // Armazena mensagens de erro (ex: URL inválida, falha de rede, etc).
  final ValueNotifier<String> erro = ValueNotifier<String>('');

  // Construtor que recebe o repositório como dependência (injeção de dependência).
  ProdutoStore({required this.repository});

  
  // Responsável por buscar os produtos da API e atualizar o estado da tela.
  Future getProdutos() async {
    // Indica que o carregamento começou (exibe loading na UI).
    isLoading.value = true;

    try {
      // Chama o repositório para buscar os produtos da API.
      final result = await repository.getProdutos();

      // Atualiza o estado com a lista de produtos recebida.
      state.value = result;

    // Captura especificamente o erro de "não encontrado" (404).
    } on NotFoundExceptions catch (e) {
      // Atualiza o estado de erro com a mensagem recebida.
      erro.value = e.toString();

    // Caso ocorra qualquer outro tipo de erro (ex: conexão, parsing, etc),
    // ele será capturado aqui.
    } catch (e) {
      erro.value = 'Erro inesperado: $e';
    }

    // Finaliza o carregamento (remove o loading da tela).
    isLoading.value = false;
  }
}
