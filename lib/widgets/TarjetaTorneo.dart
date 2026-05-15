import 'package:flutter/material.dart';
import '../models/torneos_model.dart';

class TarjetaTorneo extends StatelessWidget {
  final Torneo torneo;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;
  const TarjetaTorneo({super.key, required this.torneo, required this.onEditar, required this.onEliminar});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 280, vertical: 20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 0, 0, 0),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFA3B18A),
            blurRadius: 14,
            offset: const Offset(0, 0)
          )
        ]
      ),
      child: Row(
        children: [
          //const Icon(Icons.inventory_2_outlined, size: 40, color: Colors.red),
          CircleAvatar(
            backgroundColor: const Color(0xFF588157),
            child: Text(torneo.nombre[0].toUpperCase(), style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
            radius: 25.0,
          ),
          const SizedBox(width: 15),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(torneo.nombre, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              Text('${torneo.premio}', style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 150, 99, 99))),
              Text('${torneo.cantidadJugadores}', style: TextStyle(fontSize: 14, color: const Color.fromARGB(255, 150, 99, 99))),
            ],
          )),
          IconButton(onPressed: onEditar, icon: Icon(Icons.edit, color: Colors.orange)),
          IconButton(onPressed: onEliminar, icon: Icon(Icons.delete_forever, color: Colors.red)),
        ],
      ),
    );
  }
}