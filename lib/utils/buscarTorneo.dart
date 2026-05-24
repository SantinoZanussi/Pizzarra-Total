import '../models/torneos_model.dart';

List<Torneo> buscarTorneo(String texto, List<Torneo> torneos) {
  return torneos.where((torneo) {
    return torneo.nombre.toLowerCase().contains(texto.toLowerCase());
  }).toList();
}
