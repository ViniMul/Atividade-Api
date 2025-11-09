// Define a classe que representa um produto no sistema
class ProdutoModel {
  // Declaração dos atributos do produto.
  // Todos são obrigatórios (required) e representam os dados que vêm da API.
  final String title;        // Título ou nome do produto
  final String description;  // Descrição do produto
  final double price;        // Preço do produto
  final double rating;       // Avaliação média do produto (ex: 4.7)
  final String brand;        // Marca do produto
  final String category;     // Categoria (ex: smartphones, laptops, etc)
  final String thumbnail;    // URL da imagem principal do produto
  final List<String> images; // Lista de URLs de imagens adicionais do produto

  // Construtor da classe ProdutoModel.
  // Os campos são marcados como 'required' para garantir que sempre sejam informados.
  ProdutoModel({
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.brand,
    required this.category,
    required this.thumbnail,
    required this.images,
  });

  // Fábrica (factory constructor) usada para criar uma instância da classe
  // a partir de um mapa (Map<String, dynamic>), geralmente vindo de um JSON da API.
  factory ProdutoModel.fromMap(Map<String, dynamic> map) {
    return ProdutoModel(
      // Para cada campo, buscamos o valor no 'map' retornado pela API.
      // Caso o valor não exista (seja null), usamos um valor padrão com '??'.
      title: map['title'] ?? 'Sem título',
      description: map['description'] ?? 'Sem descrição',
      price: (map['price'] ?? 0).toDouble(),  // Converte para double caso venha int
      rating: (map['rating'] ?? 0).toDouble(),
      brand: map['brand'] ?? 'Sem marca',
      category: map['category'] ?? 'Sem categoria',
      thumbnail: map['thumbnail'] ?? '',

      // O campo 'images' vem como uma lista dinâmica, então usamos
      // 'List<String>.from()' para garantir que o tipo seja uma lista de strings.
      // Caso não venha nada, colocamos uma lista vazia.
      images: List<String>.from(map['images'] ?? []),
    );
  }
}
