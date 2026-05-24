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
  Torneo(
    nombre: 'Copa Libertadores Amateur',
    premio: 500000,
    cantidadJugadores: 16,
    jugadores: [
      'Lucas',
      'Mateo',
      'Thiago',
      'Franco',
      'Tomás',
    ],
  ),
  Torneo(
    nombre: 'Torneo Barrial Zona Norte',
    premio: 120000,
    cantidadJugadores: 10,
    jugadores: [
      'Juan',
      'Facundo',
      'Santino',
      'Benjamín',
      'Ramiro',
    ],
  ),
  Torneo(
    nombre: 'Champions League Local',
    premio: 750000,
    cantidadJugadores: 24,
    jugadores: [
      'Martín',
      'Agustín',
      'Valentino',
      'Nicolás',
      'Lautaro',
    ],
  ),
  Torneo(
    nombre: 'Copa Ciudad de Rosario',
    premio: 300000,
    cantidadJugadores: 12,
    jugadores: [
      'Enzo',
      'Bruno',
      'Joaquín',
      'Simón',
      'Bautista',
    ],
  ),
  Torneo(
    nombre: 'Liga Master Futbol 7',
    premio: 950000,
    cantidadJugadores: 20,
    jugadores: [
      'Axel',
      'Federico',
      'Dylan',
      'Máximo',
      'Ian',
    ],
  ),
  Torneo(
    nombre: 'Torneo Relámpago Nocturno',
    premio: 180000,
    cantidadJugadores: 8,
    jugadores: [
      'Alan',
      'Kevin',
      'Leandro',
      'Tobías',
      'Nahuel',
    ],
  ),
  Torneo(
    nombre: 'Copa Primavera 2026',
    premio: 420000,
    cantidadJugadores: 14,
    jugadores: [
      'Emiliano',
      'Marcos',
      'Luciano',
      'Gonzalo',
      'Pablo',
    ],
  ),
  Torneo(
    nombre: 'Liga Universitaria',
    premio: 260000,
    cantidadJugadores: 18,
    jugadores: [
      'Jeremías',
      'Alejo',
      'Cristian',
      'Ulises',
      'Matías',
    ],
  ),
  Torneo(
    nombre: 'Supercopa Regional',
    premio: 680000,
    cantidadJugadores: 22,
    jugadores: [
      'Rodrigo',
      'Ezequiel',
      'Iván',
      'Mauricio',
      'Adrián',
    ],
  ),
  Torneo(
    nombre: 'Copa Invierno Futbol 5',
    premio: 150000,
    cantidadJugadores: 10,
    jugadores: [
      'Gael',
      'Lorenzo',
      'Esteban',
      'Kevin',
      'Samuel',
    ],
  ),
  Torneo(
    nombre: 'Torneo de Verano',
    premio: 350000,
    cantidadJugadores: 16,
    jugadores: [
      'Santiago',
      'Bruno',
      'Federico',
      'Agustín',
      'Valentino',
    ],
  ),
  Torneo(
    nombre: 'Copa Ciudad de Córdoba',
    premio: 400000,
    cantidadJugadores: 12,
    jugadores: [
      'Matías',
      'Enzo',
      'Luciano',
      'Gonzalo',
      'Pablo',
    ],
  ),
  Torneo(
    nombre: 'Liga Metropolitana',
    premio: 600000,
    cantidadJugadores: 20,
    jugadores: [
      'Martín',
      'Agustín',
      'Valentino',
      'Nicolás',
      'Lautaro',
    ],
  ),
  Torneo(
    nombre: 'Copa Ciudad de Buenos Aires',
    premio: 500000,
    cantidadJugadores: 20,
    jugadores: [
      'Matías',
      'Enzo',
      'Luciano',
      'Gonzalo',
      'Pablo',
    ],
  ),
];