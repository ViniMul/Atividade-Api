

// Ela é usada para representar erros específicos no código,

class NotFoundExceptions implements Exception {
  // Mensagem de erro que será exibida quando a exceção for lançada.
  final String message;

  // Construtor que recebe a mensagem personalizada do erro.
  NotFoundExceptions(this.message);
}