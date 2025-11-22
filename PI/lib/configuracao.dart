class Configuracao {
  final int? idConfig;
  final int idBalanca;
  final double fatorCalibracao;
  final double offset;
  final String unidade;

  Configuracao({
    this.idConfig,
    required this.idBalanca,
    required this.fatorCalibracao,
    required this.offset,
    this.unidade = 'g',
  });
}
