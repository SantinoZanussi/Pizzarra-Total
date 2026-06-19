import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'models/torneos_model.dart';
import './widgets/TarjetaTorneo.dart';
import './utils/bottonEdits.dart';
import './utils/buscarTorneo.dart';
import './utils/nuevoTorneo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  print("INICIALIZANDO FIREBASE");

  final app = await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print("APP: ${app.name}");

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
  final TextEditingController controladorPremio = TextEditingController();
  final TextEditingController controladorCantidadJugadores = TextEditingController();
  final TextEditingController controladorJugadores = TextEditingController();

  final TextEditingController controladorNombreEditar = TextEditingController();
  final TextEditingController controladorPremioEditar = TextEditingController();
  final TextEditingController controladorCantidadJugadoresEditar = TextEditingController();
  final TextEditingController controladorJugadoresEditar = TextEditingController();

  final ScrollController scrollController = ScrollController();

  List<Torneo> torneosFiltrados = [];
  
  bool errorLabelNombre = false;
  bool errorLabelPrecio = false;
  bool errorLabelStock = false;

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Gestionador de torneos", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),), backgroundColor: Colors.transparent, elevation: 0, surfaceTintColor: const Color.fromARGB(255, 49, 16, 5)),    
      //backgroundColor: const Color(0xFF344E41),
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(image: AssetImage('../assets/fondo.png'), fit: BoxFit.cover),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 90),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 400,
                    height: 50,
                    child: TextField(
                    onChanged: (texto) {
                      setState(() {
                        torneosFiltrados = buscarTorneo(texto, inventario_torneos);
                      });
                    },
                    keyboardType: TextInputType.text,
                    controller: controladorNombre,
                    style: TextStyle(color: Colors.white),
                    cursorColor: const Color(0xFFA3B18A),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Buscar',
                      labelStyle: TextStyle(color: const Color(0xFFA3B18A).withAlpha(170)),
                      floatingLabelStyle: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 17),
                      enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFA3B18A), width: 0.85)),
                      focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color(0xFFDAD7CD), width: 1.5)),
                      prefixIcon: Padding(padding: const EdgeInsetsDirectional.only(start: 5), child: Icon(Icons.search, color: Color(0xFFDAD7CD)))
                    ),
                    )
                  ),
                  Row(
                    children: [
                      const Spacer(),
                      Container(
                        width: 170,
                        height: 45,
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            await nuevoTorneo(torneosFiltrados, context, setState);
                          }, 
                          icon: Icon(Icons.add, color: const Color(0xFFDAD7CD)),
                          style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(const Color.fromARGB(230, 28, 63, 24)), iconSize: WidgetStatePropertyAll<double>(25.0)),
                          label: const Text("Nuevo torneo", style: TextStyle(color: const Color(0xFFDAD7CD), fontWeight: FontWeight.bold, fontSize: 16)),
                        ),
                      ),
                      const SizedBox(width: 50.0),
                    ], 
                  )
                ],
              ),
            ),
            
            const SizedBox(height: 30.0),
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 1200,
                  child: ScrollbarTheme(
                    data: ScrollbarThemeData(
                      thumbColor: WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.dragged)) { // al arrastrar
                          return const Color.fromARGB(230, 55, 120, 46);
                        }

                        if (states.contains(WidgetState.hovered)) { // al pasar el mouse
                          return const Color.fromARGB(230, 55, 120, 46);
                        }

                        return const Color.fromARGB(230, 40, 89, 34); // normal
                      }),
                      trackColor: WidgetStatePropertyAll<Color>(Colors.black12),
                    ),

                    child: Scrollbar(
                      controller: scrollController,
                      interactive: true,
                      thumbVisibility: true,
                      thickness: 10,
                      radius: Radius.circular(16),
                      child: GridView.builder(
                        controller: scrollController,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.all(20),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          childAspectRatio: 2.2,
                        ),
                        itemCount: torneosFiltrados.length,
                        itemBuilder: (context, index) {
                          final torneo = torneosFiltrados[index];
                          return TarjetaTorneo(torneo: torneo, onEditar: (){ editar(torneo, context, controladorNombre, controladorNombreEditar, controladorPremioEditar, controladorCantidadJugadoresEditar, controladorJugadoresEditar, setState); }, onEliminar: (){ eliminar(torneo, context, torneosFiltrados, setState); });
                        },
                      ),
                    )
                  )
                ),
              )
            ),
          ],
      ),
      ),
    );
  }
  
  @override
  void initState() {
    super.initState();

    torneosFiltrados = List.from(inventario_torneos);
  }

  void dispose() {
    controladorNombre.dispose();
    controladorPremio.dispose();
    controladorCantidadJugadores.dispose();
    controladorJugadores.dispose();

    super.dispose();
  }
}