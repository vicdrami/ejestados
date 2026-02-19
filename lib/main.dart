import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  ChangeNotifierProvider(
      create: (context) => ColorIndexNotifier(),
      child: const MaterialApp(
          home: ChangeColor(),
      ),
    );
  }
}

class ChangeColor extends StatefulWidget {
  const ChangeColor({super.key});

  @override
  State<ChangeColor> createState() => _ChangeColorState();
}

class _ChangeColorState extends State<ChangeColor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cmabiar color de fondo e icono' ),
      ),
      body: Consumer<ColorIndexNotifier>(
        builder: (context, notifier, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /* Bombilla */
                Padding(
                  padding: const EdgeInsets.only(bottom: 50),
                  child: Icon(Icons.lightbulb, color: notifier.colorIndex < 0 ? Colors.grey : notifier.colors[notifier.colorIndex], size: 100),
                ),
                /* Botones */
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: notifier.colorIndex == 0 ? Colors.red : Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: () {
                          notifier.changeColor(0);
                        },
                        child: const Text('Rojo'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 15, left: 15),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: notifier.colorIndex == 1 ? Colors.green : Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: () {
                          notifier.changeColor(1);
                        },
                        child: const Text('Verde'),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 15),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: notifier.colorIndex == 2 ? Colors.blue : Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: () {
                          notifier.changeColor(2);
                        },
                        child: const Text('Azul'),
                      ),
                    )
                  ],
                )
              ],
            )
          );
        },
      ), 
    );
  }
}

class ColorIndexNotifier extends ChangeNotifier{
  // Índice y lista de colores
  int colorIndex = -1;

  final List <Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
  ];
 
 void changeColor(int index) {
    colorIndex = colorIndex != index ? index : -1;
    notifyListeners();
  }
}