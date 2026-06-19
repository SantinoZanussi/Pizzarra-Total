  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'package:flutter/material.dart';
  import '../models/torneos_model.dart';

  Future<void> nuevoTorneo(List<Torneo> torneosFiltrados, BuildContext context, Function(VoidCallback) setState) async {

    final TextEditingController controladorNombreTorneo = TextEditingController();
    final TextEditingController controladorPremioTorneo = TextEditingController();
    final TextEditingController controladorCantidadJugadoresTorneo = TextEditingController();
    final TextEditingController controladorJugadoresTorneo = TextEditingController();

    final coleccionRegistrosTorneos = FirebaseFirestore.instance.collection("contadorTorneos");
    List<String> jugadores = [];
    int _contador = 0;

      Future<void> _incrementarContadorTornes() async {
        try {
          setState(() {
            _contador++;
          });

          await coleccionRegistrosTorneos.add({
            "número": _contador,
            "timestamp": DateTime.now(),
            "texto": "asd",
          });
          
        } on FirebaseException catch (e) {
          debugPrint("Firebase error: ${e.code}");
          debugPrint("Firebase error: ${e.message}");
        } catch (e,st) {
          debugPrint("Error: $e");
          debugPrint("$st");
        }
      }

      showDialog(
        context: context, 
        builder: (context) {
          return AlertDialog(
            title: Text("Nuevo torneo", style: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 25),),
            icon: Icon(Icons.add, color: const Color(0xFFDAD7CD), size: 50),
            backgroundColor: const Color.fromARGB(230, 28, 63, 24),
            shadowColor: const Color(0xFFA3B18A),
            elevation: 20,
            content: Container(
              width: 700,
              height: 300,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 10),
                  TextField(
                    controller: controladorNombreTorneo,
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
                    controller: controladorPremioTorneo,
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
                    controller: controladorCantidadJugadoresTorneo,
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
                    controller: controladorJugadoresTorneo,
                    style: TextStyle(color: Colors.white),
                    cursorColor: const Color(0xFFA3B18A),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Lista de jugadores (separados por coma)",
                      labelStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170)),
                      floatingLabelStyle: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 17),
                      enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFA3B18A), width: 0.85)),
                      focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFDAD7CD), width: 1.5)),
                      helperText: "Ejemplo: Juan, María, Pedro",
                      helperStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170), fontStyle: FontStyle.italic)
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
                onPressed: () async {
                  jugadores = controladorJugadoresTorneo.text.split(',').map((jugador) => jugador.trim()).toList();
                  bool hayNumeros = jugadores.any((jugador) => RegExp(r'\d').hasMatch(jugador));

                  if (controladorNombreTorneo.text.isEmpty || controladorPremioTorneo.text.isEmpty || controladorCantidadJugadoresTorneo.text.isEmpty || controladorJugadoresTorneo.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Todos los campos tienen que ser rellenados.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );

                    return;
                  }

                  if (int.tryParse(controladorPremioTorneo.text) == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('El premio tiene que ser un número.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );

                    return;
                  }

                  if (int.parse(controladorPremioTorneo.text) < 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('El premio no puede ser negativo.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );

                    return;
                  }

                  if (int.tryParse(controladorCantidadJugadoresTorneo.text) == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('La cantidad de jugadores tiene que ser un número.', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18),),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );

                    return;
                  }

                  if (jugadores.length != int.parse(controladorCantidadJugadoresTorneo.text)) {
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

                  await _incrementarContadorTornes();

                  setState(() {                  
                    final nuevoTorneo = Torneo(
                      nombre: controladorNombreTorneo.text, 
                      premio: double.parse(controladorPremioTorneo.text), 
                      cantidadJugadores: int.parse(controladorCantidadJugadoresTorneo.text), 
                      jugadores: jugadores
                    );

                    inventario_torneos.add(nuevoTorneo);
                    torneosFiltrados.add(nuevoTorneo);
                  });

                  Navigator.pop(context);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Torneo creado', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 18),),
                      backgroundColor: Colors.green,
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(const Color.fromARGB(255, 58, 132, 60))),
                child: Container(
                  width: 90,
                  height: 35,
                  alignment: Alignment.center,
                  child: Text("Crear", style: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.w800, fontSize: 18),),
                )
              )
            ],
          );
        }
      );
    }
  