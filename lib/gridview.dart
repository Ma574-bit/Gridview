import "package:flutter/material.dart";

class GridExample extends StatefulWidget {
  const GridExample({super.key});

  @override
  State<GridExample> createState() => _GridExampleState();
}

class _GridExampleState extends State<GridExample> {
  final List<String> list = List<String>.generate(100, (i) => 'Item ${i + 1}');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Grid Example"),
        backgroundColor: const Color.fromARGB(255, 26, 179, 209),
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        itemCount: list.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue,
                  Colors.cyan,
                  Colors.teal,
                  Colors.lightBlueAccent,
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.flutter_dash,
                  color: const Color.fromARGB(255, 234, 244, 46),
                  size: 64,
                ),
                const SizedBox(height: 8),
                Text(
                  list[index],
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black,
                        offset: Offset(1, 1),
                        blurRadius: 1,
                      ),
                      Shadow(
                        color: Colors.black,
                        offset: Offset(-1, -1),
                        blurRadius: 1,
                      ),
                      Shadow(
                        color: Colors.black,
                        offset: Offset(1, -1),
                        blurRadius: 1,
                      ),
                      Shadow(
                        color: Colors.black,
                        offset: Offset(-1, 1),
                        blurRadius: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
