import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class TabsScreen extends StatelessWidget {
  const TabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Catálogo Damas y Caballeros'),
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            bottom: const TabBar(
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
              tabs: [
                Tab(text: 'Damas'),
                Tab(text: 'Caballeros'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              CategoryContent(
                categoryName: 'Damas',
                imagePath: 'assets/labial.jpg',
                textFilePath: 'assets/damas.txt',
              ),
              CategoryContent(
                categoryName: 'Caballeros',
                imagePath: 'assets/perfume.jpg',
                textFilePath: 'assets/caballeros.txt',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryContent extends StatefulWidget {
  final String categoryName;
  final String imagePath;
  final String textFilePath;

  const CategoryContent({
    super.key,
    required this.categoryName,
    required this.imagePath,
    required this.textFilePath,
  });

  @override
  State<CategoryContent> createState() => _CategoryContentState();
}

class _CategoryContentState extends State<CategoryContent> {
  String textFromFile = 'Cargando...';
  bool isLoading = true;
  bool imageError = false;

  @override
  void initState() {
    super.initState();
    _loadFileData();
  }

  _loadFileData() async {
    try {
      String response = await rootBundle.loadString(widget.textFilePath);
      setState(() {
        textFromFile = response;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        textFromFile = 'Error al cargar el texto';
        isLoading = false;
      });
    }
  }

  _goBackToHome() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Imagen desde assets con manejo de errores
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: imageError
                      ? Container(
                          color: Colors.grey[200],
                          child: Icon(
                            widget.categoryName == 'Damas'
                                ? Icons.woman
                                : Icons.man,
                            size: 80,
                            color: Colors.grey[600],
                          ),
                        )
                      : Image.asset(
                          widget.imagePath,
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            // addPostFrameCallback para evitar errores de setState durante build
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (!imageError) {
                                setState(() {
                                  imageError = true;
                                });
                              }
                            });
                            return Container(
                              color: Colors.grey[200],
                              child: Icon(
                                widget.categoryName == 'Damas'
                                    ? Icons.woman
                                    : Icons.man,
                                size: 80,
                                color: Colors.grey[600],
                              ),
                            );
                          },
                        ),
                ),
              ),
              const SizedBox(height: 20),

              // Contenido del texto
              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                        child: Text(
                          textFromFile,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                            color: Colors.black54,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
              ),
              const SizedBox(height: 20),

              // Botón volver a inicio
              ElevatedButton(
                onPressed: _goBackToHome,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  backgroundColor: const Color.fromARGB(255, 178, 71, 255),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Volver al Inicio',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
