import 'package:flutter/material.dart';
import '../models/torneos_model.dart';

class TarjetaTorneo extends StatelessWidget {
  final Torneo torneo;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;

  const TarjetaTorneo({
    super.key,
    required this.torneo,
    required this.onEditar,
    required this.onEliminar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color.fromARGB(230, 28, 63, 24),
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.25),
            blurRadius: 18,
            spreadRadius: 2,
            offset: const Offset(0, 0),
          )
        ],
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          // Avatar
          CircleAvatar(
            radius: 32,
            backgroundColor: const Color(0xFF588157),

            child: Text(
              torneo.nombre[0].toUpperCase(),
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          // Info
          Column(
            children: [

              Text(
                torneo.nombre,
                textAlign: TextAlign.center,

                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Premio: ${torneo.premio}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFFA3B18A),
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Cantidad de jugadores: ${torneo.cantidadJugadores}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFFA3B18A),
                ),
              ),
            ],
          ),

          // Botones
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              IconButton(
                onPressed: onEditar,
                icon: const Icon(
                  Icons.edit_note_rounded,
                  color: Color.fromARGB(255, 57, 203, 20),
                  size: 30,
                ),
              ),

              const SizedBox(width: 10),

              IconButton(
                onPressed: onEliminar,
                icon: const Icon(
                  Icons.delete_forever,
                  color: Colors.redAccent,
                  size: 28,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}