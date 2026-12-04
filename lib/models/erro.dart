class Erro extends Error {
  final String mensagem;
  final String tipo;
  Erro({
    required this.mensagem,
    required this.tipo
  });
}
