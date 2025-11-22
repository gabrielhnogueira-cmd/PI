class Evento {
  final int? idEvento;
  final int idBalanca;
  final String situacao;
  final DateTime? registradoEm;

  Evento({
    this.idEvento,
  required this.idBalanca,
  required this.situacao,
  this.registradoEm,
  });
}
