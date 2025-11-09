// Importa a biblioteca para trabalhar com JSON (necessária para converter o retorno da API).
import 'dart:convert';

// Importa a exceção personalizada que será lançada em caso de erro (ex: 404).
import 'package:atividade_api/app/data/http/exceptions.dart';

// Importa o cliente HTTP criado anteriormente (HttpClient e IHttpClient).
import 'package:atividade_api/app/data/http/https_client.dart';

// Importa o modelo de produto, que será usado para converter os dados da API em objetos Dart.
import 'package:atividade_api/app/data/models/produto_model.dart';


// Define o contrato (estrutura) que toda classe de repositório de produtos deve seguir.
// Assim, é possível trocar a implementação sem impactar o restante do sistema.
abstract class IProdutoReposity {
  // Método que deverá retornar uma lista de produtos vindos da API.
  Future<List<ProdutoModel>> getProdutos();
}


// Implementa o contrato definido acima e usa o HttpClient para buscar os dados.
class ProdutoRepository implements IProdutoReposity {

  // Dependência injetada: o cliente HTTP.
  // Isso permite trocar facilmente a implementação (ex: usar um cliente fake em testes).
  final IHttpClient client;

  // Construtor com 'required' garante que o client sempre seja informado.
  ProdutoRepository({required this.client});


  // Faz uma requisição HTTP para buscar os produtos e retorna uma lista de ProdutoModel.
  @override
  Future<List<ProdutoModel>> getProdutos() async {

    // Faz a requisição GET para a API de produtos.
    final response = await client.get(
      url: 'https://dummyjson.com/products',
    );


    // Se o status for 200 (OK), significa que a API respondeu corretamente.
    if (response.statusCode == 200) {
      // Lista onde serão armazenados os produtos convertidos do JSON.
      final List<ProdutoModel> produtos = [];

      // Decodifica o corpo da resposta (JSON → Map<String, dynamic>).
      final body = jsonDecode(response.body);

      // O campo 'products' da API contém uma lista de produtos.
      // Para cada item, convertemos para ProdutoModel e adicionamos à lista.
      body['products'].map((item) {
        final ProdutoModel produto = ProdutoModel.fromMap(item);
        produtos.add(produto);
      }).toList();

      // Retorna a lista final de produtos.
      return produtos;

    // Se o status for 404, a URL não foi encontrada.
    } else if (response.statusCode == 404) {
      throw NotFoundExceptions('A URL não é válida');

    // Para qualquer outro erro (ex: 500, 403, etc), lançamos uma exceção genérica.
    } else {
      throw Exception('Não foi possível carregar os produtos');
    }
  }
}
