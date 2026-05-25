import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Presentacion Aprendiz",
      home: ConfirmarAsistencia(),
    );
  }
}

class ContadorPuntos extends StatefulWidget {
  @override
  State<ContadorPuntos> createState() => _ContadorPuntosState();
}

class _ContadorPuntosState extends State<ContadorPuntos> {
  int puntos = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contador de puntos")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Puntaje: $puntos", style: TextStyle(fontSize: 30)),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  puntos++;
                });
              },
              child: Text("Sumar"),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  puntos--;
                });
              },
              child: Text("Restar"),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  puntos = 0;
                });
              },
              child: Text("Reiniciar"),
            ),
          ],
        ),
      ),
    );
  }
}

class MensajesMotivacionales extends StatefulWidget {
  @override
  State<MensajesMotivacionales> createState() => _MensajesMotivacionalesState();
}

class _MensajesMotivacionalesState extends State<MensajesMotivacionales> {
  List<String> mensajes = [
    "Sigue practicando",
    "Vas muy bien",
    "No te rindas",
    "Cada error también enseña",
  ];

  int indice = 0;

  void cambiarMensaje() {
    setState(() {
      indice++;

      if (indice >= mensajes.length) {
        indice = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mensajes Motivacionales")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              mensajes[indice],
              style: TextStyle(fontSize: 25),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: cambiarMensaje,
              child: Text("Cambiar mensaje"),
            ),
          ],
        ),
      ),
    );
  }
}

class CambioColor extends StatefulWidget {
  @override
  State<CambioColor> createState() => _CambioColorState();
}

class _CambioColorState extends State<CambioColor> {
  Color colorTarjeta = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cambiar Color")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(width: 250, height: 150, color: colorTarjeta),
          ),

          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    colorTarjeta = Colors.blue;
                  });
                },
                child: Text("Azul"),
              ),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    colorTarjeta = Colors.green;
                  });
                },
                child: Text("Verde"),
              ),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    colorTarjeta = Colors.red;
                  });
                },
                child: Text("Rojo"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MostrarInformacion extends StatefulWidget {
  @override
  State<MostrarInformacion> createState() => _MostrarInformacionState();
}

class _MostrarInformacionState extends State<MostrarInformacion> {
  bool mostrar = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Información Flutter")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "¿Qué es Flutter?",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            if (mostrar)
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  "Flutter es un framework de Google "
                  "para crear aplicaciones móviles.",
                  textAlign: TextAlign.center,
                ),
              ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  mostrar = !mostrar;
                });
              },
              child: Text(
                mostrar ? "Ocultar información" : "Mostrar información",
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FormularioSimple extends StatefulWidget {
  @override
  State<FormularioSimple> createState() => _FormularioSimpleState();
}

class _FormularioSimpleState extends State<FormularioSimple> {
  TextEditingController nombreController = TextEditingController();

  TextEditingController programaController = TextEditingController();

  TextEditingController ciudadController = TextEditingController();

  String resultado = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Formulario")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: InputDecoration(labelText: "Nombre"),
            ),

            TextField(
              controller: programaController,
              decoration: InputDecoration(labelText: "Programa"),
            ),

            TextField(
              controller: ciudadController,
              decoration: InputDecoration(labelText: "Ciudad"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  resultado =
                      "Hola, ${nombreController.text}. "
                      "Estudias ${programaController.text} "
                      "y vives en ${ciudadController.text}.";
                });
              },
              child: Text("Mostrar"),
            ),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

class ConfirmarAsistencia extends StatefulWidget {
  @override
  State<ConfirmarAsistencia> createState() => _ConfirmarAsistenciaState();
}

class _ConfirmarAsistenciaState extends State<ConfirmarAsistencia> {
  bool asistencia = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Asistencia")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CheckboxListTile(
              title: Text("Confirmar asistencia"),
              value: asistencia,
              onChanged: (value) {
                setState(() {
                  asistencia = value!;
                });
              },
            ),

            Text(
              asistencia ? "Asistencia confirmada" : "Asistencia pendiente",
              style: TextStyle(fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}
