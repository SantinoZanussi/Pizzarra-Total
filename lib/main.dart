import 'package:flutter/material.dart';
import 'models/torneos_model.dart';
import './widgets/TarjetaTorneo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'Pizarra Total',
      home: ListaTorneos(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ListaTorneos extends StatefulWidget {
  const ListaTorneos({super.key});

  @override
  State<ListaTorneos> createState() => _ListaTorneosState();
}

class _ListaTorneosState extends State<ListaTorneos> {

  final TextEditingController controladorNombre = TextEditingController();
  final TextEditingController controladorPrecio = TextEditingController();
  final TextEditingController controladorStock = TextEditingController();

  final TextEditingController controladorNombreEditar = TextEditingController();
  final TextEditingController controladorPrecioEditar = TextEditingController();
  final TextEditingController controladorStockEditar = TextEditingController();

  bool errorLabelNombre = false;
  bool errorLabelPrecio = false;
  bool errorLabelStock = false;
  
  void editar(int index) {

    controladorNombreEditar.text = inventario_torneos[index].nombre;
    controladorPrecioEditar.text = inventario_torneos[index].premio.toString();
    controladorStockEditar.text = inventario_torneos[index].cantidadJugadores.toString();

    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          title: Text("Editar producto", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controladorNombreEditar,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Nombre",
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                keyboardType: TextInputType.number,
                controller: controladorPrecioEditar,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Precio"
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                keyboardType: TextInputType.number,
                controller: controladorStockEditar,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Stock"
                ),
              ),
            ],
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.red)),
              child: Text("Cancelar", style: TextStyle(color: Colors.white),)
            ),
            TextButton(
              onPressed: () {
                setState(() {                  
                  inventario_torneos[index].nombre = controladorNombreEditar.text;
                  inventario_torneos[index].premio = double.parse(controladorPrecioEditar.text);
                  inventario_torneos[index].cantidadJugadores = int.parse(controladorStockEditar.text);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Producto editado', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 18),),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.green)),
              child: Text("Confirmar", style: TextStyle(color: Colors.white))
            )
          ],
        );
      }
    );
  }
  
  void eliminar(int index) {
    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          title: Text("¿Estás seguro de querer eliminar este producto?", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          content: Text("Esta acción no se puede deshacer.", style: TextStyle(fontStyle: FontStyle.italic)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancelar", style: TextStyle(color: Colors.black),)
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  inventario_torneos.removeAt(index);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Producto eliminado', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 18),),
                    backgroundColor: Colors.red,
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.red)),
              child: Text("Confirmar", style: TextStyle(color: Colors.white))
            )
          ],
        );
      }
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Gestionador de torneos", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),), backgroundColor: const Color(0xFF344E41), surfaceTintColor: const Color.fromARGB(255, 49, 16, 5)),
      
      backgroundColor: const Color(0xFF344E41),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.all(10.0),
            child: Row(
            children: [
              const SizedBox(width: 15.0),

              Expanded(
                child: TextField(
                  keyboardType: TextInputType.text,
                  controller: controladorNombre,
                  style: TextStyle(color: Colors.white),
                  cursorColor: const Color(0xFFA3B18A),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Nombre',
                    errorText: errorLabelNombre ? "Es necesario rellenar este campo" : null,
                    labelStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170)),
                    floatingLabelStyle: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 17),
                    enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFA3B18A), width: 0.85)),
                    focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFDAD7CD), width: 1.5)),
                    ),
                ), 
              ),

              const SizedBox(width: 25.0),

              Expanded(
                child: TextField(
                  keyboardType: TextInputType.text,
                  controller: controladorPrecio,
                  style: TextStyle(color: Colors.white),
                  cursorColor: const Color(0xFFA3B18A),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Premio',
                    errorText: errorLabelPrecio ? "Es necesario rellenar este campo" : null,
                    labelStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170)),
                    floatingLabelStyle: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 17),
                    enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFA3B18A), width: 0.85)),
                    focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFDAD7CD), width: 1.5)),
                    ),
                ),  
              ),

              const SizedBox(width: 25.0),

              Expanded(
                child: TextField(
                  keyboardType: TextInputType.text,
                  controller: controladorStock,
                  style: TextStyle(color: Colors.white),
                  cursorColor: const Color(0xFFA3B18A),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Cantidad de jugadores',
                    errorText: errorLabelStock ? "Es necesario rellenar este campo" : null,
                    labelStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170)),
                    floatingLabelStyle: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 17),
                    enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFA3B18A), width: 0.85)),
                    focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFDAD7CD), width: 1.5)),
                    ),
                ), 
              ),

              const SizedBox(width: 15.0),

              ElevatedButton.icon(
                onPressed: (){
                  if (controladorNombre.text.isNotEmpty && controladorPrecio.text.isNotEmpty && controladorStock.text.isNotEmpty) {
                    setState(() {
                      inventario_torneos.add(
                        Torneo(nombre: controladorNombre.text, premio: double.parse(controladorPrecio.text), cantidadJugadores: int.parse(controladorStock.text), jugadores: [])
                      );

                      controladorNombre.clear();
                      controladorPrecio.clear();
                      controladorStock.clear();

                      errorLabelNombre = false;
                      errorLabelPrecio = false;
                      errorLabelStock = false;
                    });
                  } else {
                    setState(() {
                      if (!controladorNombre.text.isNotEmpty) { errorLabelNombre = true; }
                      if (!controladorPrecio.text.isNotEmpty) { errorLabelPrecio = true; }
                      if (!controladorStock.text.isNotEmpty) { errorLabelStock = true; }
                    });
                  }
                }, 
                icon: Icon(Icons.drive_folder_upload_rounded, color: Colors.green,),
                label: const Text("Subir", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 20),),
              ),

              const SizedBox(width: 15.0),
            ], 
            )
          ),

          Expanded(
            child: ListView.builder(
            itemCount: inventario_torneos.length, //10
            itemBuilder: (BuildContext context, int index) {
                final torneoActual = inventario_torneos[index];
                return TarjetaTorneo(torneo: torneoActual, onEditar: (){ editar(index); }, onEliminar: () { eliminar(index); });
            }
            ),
          ),
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    controladorNombre.dispose();
    controladorPrecio.dispose();
    controladorStock.dispose();

    super.dispose();
  }
}