
import 'package:http/http.dart' as http;


// Define um "contrato" para qualquer cliente HTTP.

abstract class IHttpClient {

  // Método que deverá ser implementado pelas classes que usarem essa interface.
  // O método 'get' faz uma requisição HTTP do tipo GET.
  // O parâmetro 'url' é obrigatório (required).
  Future get({required String url});
}


// Implementa a interface IHttpClient e realiza a requisição HTTP real usando o pacote 'http'.
class HttpClient implements IHttpClient {

  // Cria uma instância do cliente HTTP do pacote 'http'.
  // É através dele que as requisições são enviadas para a internet.
  final client = http.Client();


  // O método retorna a resposta da requisição (um objeto do tipo http.Response).
  @override
  Future get({required String url}) async {
    // Converte a String em um objeto Uri (necessário para o método .get do pacote http).
    // 'await' é usado para esperar o resultado da requisição antes de retornar.
    return await client.get(Uri.parse(url));
  }
}
