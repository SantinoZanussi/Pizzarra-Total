class Torneo {
  String nombre;
  double premio;
  int cantidadJugadores;
  List jugadores;

  Torneo({
    required this.nombre,
    required this.premio,
    required this.cantidadJugadores,
    required this.jugadores,
  });
}

List<Torneo> inventario_torneos = [
  Torneo(nombre: 'Teclado Mecánico Redragon', premio: 45000, cantidadJugadores: 15, jugadores: []),
  Torneo(nombre: 'Mouse Inalámbrico Logitech', premio: 22000, cantidadJugadores: 8, jugadores: []),
  Torneo(nombre: 'Monitor 24" Full HD Samsung', premio: 180000, cantidadJugadores: 4, jugadores: []),
  Torneo(nombre: 'Notebook Gamer Asus ROG', premio: 1500000, cantidadJugadores: 2, jugadores: []),
  Torneo(nombre: 'Disco SSD 512GB Kingston', premio: 55000, cantidadJugadores: 20, jugadores: []),
  Torneo(nombre: 'Memoria RAM 16GB DDR4 Corsair', premio: 48000, cantidadJugadores: 12, jugadores: []),
  Torneo(nombre: 'Auriculares HyperX Cloud', premio: 85000, cantidadJugadores: 6, jugadores: []),
  Torneo(nombre: 'Cable HDMI 2 Metros', premio: 5000, cantidadJugadores: 50, jugadores: []),
  Torneo(nombre: 'Fuente de Alimentación 600W EVGA', premio: 95000, cantidadJugadores: 5, jugadores: []),
  Torneo(nombre: 'Gabinete ATX con Ventilación', premio: 70000, cantidadJugadores: 3, jugadores: []),
];
