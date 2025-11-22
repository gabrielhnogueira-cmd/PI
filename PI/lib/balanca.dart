class Balanca {
  final int? idBalanca;
  final int idUsuario;
  final String identificacao;
  final String? localizacao;

  Balanca({
    this.idBalanca,
    required this.idUsuario,
    required this.identificacao,
    this.localizacao,
  });
}
