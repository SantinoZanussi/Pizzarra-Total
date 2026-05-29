import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/torneos_model.dart';
import '../utils/buscarTorneo.dart';

void editar(Torneo torneo, BuildContext context, TextEditingController controladorNombre, TextEditingController controladorNombreEditar, TextEditingController controladorPremioEditar, TextEditingController controladorCantidadJugadoresEditar, TextEditingController controladorJugadoresEditar, Function(VoidCallback) setState) {

    controladorNombreEditar.text = torneo.nombre;
    controladorPremioEditar.text = torneo.premio.toString();
    controladorCantidadJugadoresEditar.text = torneo.cantidadJugadores.toString();
    controladorJugadoresEditar.text = torneo.jugadores.join(', ');

    List<String> jugadores = [];

    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          title: Text("Editar torneo", style: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold)),
          icon: Icon(Icons.edit, color: const Color(0xFFDAD7CD), size: 50),
          backgroundColor: const Color.fromARGB(230, 28, 63, 24),
          shadowColor: const Color(0xFFA3B18A),
          elevation: 20,
          content: Container(
            width: 350,
            height: 300,
            child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              TextField(
                controller: controladorNombreEditar,
                keyboardType: TextInputType.text,
                style: TextStyle(color: Colors.white),
                cursorColor: const Color(0xFFA3B18A),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Nombre",
                  labelStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170)),
                  floatingLabelStyle: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 17),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFA3B18A), width: 0.85)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFDAD7CD), width: 1.5)),
                ),
              ),
              const SizedBox(height: 25),
              TextField(
                keyboardType: TextInputType.number,
                controller: controladorPremioEditar,
                style: TextStyle(color: Colors.white),
                cursorColor: const Color(0xFFA3B18A),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Premio",
                  labelStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170)),
                  floatingLabelStyle: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 17),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFA3B18A), width: 0.85)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFDAD7CD), width: 1.5)),
                ),
              ),
              const SizedBox(height: 25),
              TextField(
                keyboardType: TextInputType.number,
                controller: controladorCantidadJugadoresEditar,
                style: TextStyle(color: Colors.white),
                cursorColor: const Color(0xFFA3B18A),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Cantidad de jugadores",
                  labelStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170)),
                  floatingLabelStyle: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 17),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFA3B18A), width: 0.85)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFDAD7CD), width: 1.5)),
                ),
              ),
              const SizedBox(height: 25),
              TextField(
                keyboardType: TextInputType.text,
                controller: controladorJugadoresEditar,
                style: TextStyle(color: Colors.white),
                cursorColor: const Color(0xFFA3B18A),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Lista de jugadores (separados por coma)",
                  labelStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170)),
                  floatingLabelStyle: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 17),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFA3B18A), width: 0.85)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFDAD7CD), width: 1.5)),
                ),
              ),
            ],
          ),
          
          ),
        
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.red)),
              child: Container(
                width: 90,
                height: 35,
                alignment: Alignment.center,
                child: Text("Cancelar", style: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.w800, fontSize: 18),),
              )
            ),
            TextButton(
              onPressed: () {
                jugadores = controladorJugadoresEditar.text.split(',').map((jugador) => jugador.trim()).toList();
                bool hayNumeros = jugadores.any((jugador) => RegExp(r'\d').hasMatch(jugador));

                if (controladorNombreEditar.text.isEmpty || controladorPremioEditar.text.isEmpty || controladorCantidadJugadoresEditar.text.isEmpty || controladorJugadoresEditar.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Todos los campos tienen que ser rellenados.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );

                  return;
                }

                if (int.tryParse(controladorPremioEditar.text) == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('El premio tiene que ser un número.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );

                  return;
                }

                if (int.parse(controladorPremioEditar.text) < 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('El premio no puede ser negativo.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );

                  return;
                }

                if (int.tryParse(controladorCantidadJugadoresEditar.text) == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('La cantidad de jugadores tiene que ser un número.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );

                  return;
                }

                if (jugadores.length != int.parse(controladorCantidadJugadoresEditar.text)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('La cantidad de jugadores no pueden ser negativos y tienen que ser la misma cantidad que hay en su lista.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );
                  
                  return;
                }

                if (hayNumeros) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Los nombres de la lista no pueden contener números.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );

                  return;
                }

                if (torneo.nombre == controladorNombreEditar.text && torneo.premio == double.parse(controladorPremioEditar.text) && torneo.cantidadJugadores == int.parse(controladorCantidadJugadoresEditar.text) && listEquals(torneo.jugadores, jugadores)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Torneo no modificado.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                      backgroundColor: Colors.green,
                      duration: Duration(seconds: 2),
                    ),
                  );

                  Navigator.pop(context);
                  
                  return;
                }

                setState(() {                  
                  torneo.nombre = controladorNombreEditar.text;
                  torneo.premio = double.parse(controladorPremioEditar.text);
                  torneo.cantidadJugadores = int.parse(controladorCantidadJugadoresEditar.text);
                  torneo.jugadores = controladorJugadoresEditar.text.split(',').map((s) => s.trim()).toList();
                });

                buscarTorneo(controladorNombre.text, inventario_torneos);

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Torneo editado', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 18),),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.green)),
              child: Container(
                width: 90,
                height: 35,
                alignment: Alignment.center,
                child: Text("Confirmar", style: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.w800, fontSize: 18),),
              )
            )
          ],
        );
      }
    );
  }
    
void eliminar(Torneo torneo, BuildContext context, List torneosFiltrados, Function(VoidCallback) setState) {
  showDialog(
    context: context, 
    builder: (context) {
      return AlertDialog(
        title: Text("¿Estás seguro de querer eliminar este torneo?", style: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold)),
        content: Text("Esta acción no se puede deshacer.", style: TextStyle(fontStyle: FontStyle.italic, color: const Color(0xFFA3B18A).withAlpha(170), fontSize: 16)),
        icon: Icon(Icons.delete, color: Colors.redAccent, size: 50),
        backgroundColor: const Color.fromARGB(230, 28, 63, 24),
        shadowColor: const Color(0xFFA3B18A),
        elevation: 20,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Cancelar", style: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 16),)
          ),
          TextButton(
            onPressed: () {
              setState(() {
                inventario_torneos.remove(torneo);
                torneosFiltrados.remove(torneo);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Torneo eliminado', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                  backgroundColor: Colors.red,
                  duration: Duration(seconds: 1),
                ),
              );
            },
            style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.red)),
            child: Container(
              width: 80,
              height: 25,
              alignment: Alignment.center,
              child: Text("Eliminar", style: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 16),),
            )
          )
        ],
      );
    }
  );
}
    