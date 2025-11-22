class LeituraPeso {
  final int? idLeitura;
  final int idBalanca;
  final double peso;
  final DateTime? registradoEm;

  LeituraPeso({
    this.idLeitura,
    required this.idBalanca,
    required this.peso,
    this.registradoEm,
  });
}
