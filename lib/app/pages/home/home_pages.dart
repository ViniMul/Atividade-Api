// Importa as classes necessárias do projeto.
import 'package:atividade_api/app/data/http/https_client.dart';
import 'package:atividade_api/app/data/repositories/produto_repository.dart';
import 'package:atividade_api/app/pages/home/stores/produto_store.dart';
import 'package:flutter/material.dart';


// Tela principal da aplicação que exibe a lista de produtos.
// É um StatefulWidget pois o conteúdo muda dinamicamente
// conforme o estado do ProdutoStore muda (carregando, erro, dados).
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}


class _HomePageState extends State<HomePage> {

  // Instancia o ProdutoStore, que gerencia os dados e o estado da tela.
  // Ele precisa de um repositório, que por sua vez usa um cliente HTTP.
  final ProdutoStore store = ProdutoStore(
    repository: ProdutoRepository(client: HttpClient()),
  );

  // O método initState é chamado assim que o widget é criado.
  // Aqui iniciamos a busca dos produtos automaticamente ao abrir a tela.
  @override
  void initState() {
    super.initState();
    store.getProdutos();
  }

  // Método principal de construção da interface (UI).
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Atividad APIs',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // O corpo da tela usa um AnimatedBuilder, que escuta mudanças nos estados:
      // - isLoading (carregando)
      // - erro (mensagem de erro)
      // - state (lista de produtos)
      // Sempre que algum deles muda, a interface é reconstruída.
      body: AnimatedBuilder(
        animation: Listenable.merge([store.isLoading, store.erro, store.state]),
        builder: (context, child) {

          // 🔄 1. Exibe o indicador de carregamento enquanto os dados estão sendo buscados.
          if (store.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ 2. Se ocorreu um erro (mensagem não vazia), mostra a mensagem de erro.
          if (store.erro.value.isNotEmpty) {
            return Center(
              child: Text(
                store.erro.value,
                style: const TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
                textAlign: TextAlign.center,
              ),
            );
          }

          // 🟡 3. Caso a requisição tenha dado certo, mas a lista esteja vazia.
          if (store.state.value.isEmpty) {
            return const Center(
              child: Text(
                'Nenhum Item na lista',
                style: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
                textAlign: TextAlign.center,
              ),
            );
          }

          // ✅ 4. Caso os produtos tenham sido carregados com sucesso.
          // Mostramos a lista de produtos usando ListView.separated.
          return ListView.separated(
            separatorBuilder: (context, index) => const SizedBox(height: 32),
            padding: const EdgeInsets.all(16),
            itemCount: store.state.value.length,
            itemBuilder: (_, index) {
              final item = store.state.value[index]; // Produto atual

              return Column(
                children: [
                  // Exibe a imagem principal (thumbnail) do produto.
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(item.thumbnail, fit: BoxFit.cover),
                  ),

                  // Exibe o nome do produto logo abaixo da imagem.
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      item.title,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: 24,
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
