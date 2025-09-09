import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'pages/pageNavegator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String textFromFile = 'Bienvenido a mi tienda catálogo';

  getData() async {
    String response;
    response = await rootBundle.loadString(
      'archivos_texto/mis_pensamientos.txt',
    );
    setState(() {
      textFromFile = response;
    });
  }

  clear() {
    setState(() {
      textFromFile = 'Vacío';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              textFromFile,
              style: Theme.of(context).textTheme.headlineSmall,
            ),

            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                // Navegar a TabsScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TabsScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                backgroundColor: const Color.fromARGB(255, 178, 71, 255),
              ),
              child: const Text(
                'Ingresar',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
