import 'package:flutter/material.dart';
import 'grid.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyWidget(),
    );
  }
}

// class App extends StatelessWidget {
//   const App({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
         
//           title: const Text("Beautiful Container"),
//           backgroundColor: Colors.deepPurple,
//         ),
//         body: Center(
//           child: Container(
//             height: 220,
//             width: 220,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(25),

//               gradient: const LinearGradient(
//                 colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),

//               boxShadow: const [
//                 BoxShadow(
//                   color: Colors.black38,
//                   blurRadius: 10,
//                   offset: Offset(5, 5),
//                 ),
//               ],
//             ),

//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(25),
//               child: Stack(
//                 children: [
          
//                   Image.asset(
//                     'images/Baby Dragon.jpg',
//                     fit: BoxFit.cover,
//                     width: double.infinity,
//                     height: double.infinity,
//                   ),

                
//                 Container(color: Colors.black.withValues(alpha: 0.3)),
//                   const Center(
//                     child: Text(
//                       "Hello Divyanshi",
//                       style: TextStyle(
//                         color: Color.fromARGB(255, 202, 82, 82),
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }























































// class MyWidget extends StatelessWidget {
//   const MyWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const App());
// }

// class App extends StatelessWidget {
//   const App({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text("Container Demo")),
//         body: Center(
//           child: Container(
//             height: 200,
//             width: 200,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(
//               color: const Color.fromARGB(255, 136, 54, 244),
//               borderRadius: BorderRadius.circular(20),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black,
//                   blurRadius: 5,
//                   offset: Offset(5, 5),
//                 ),
//               ],
//             ),
//             child: Text("Hello World", style: TextStyle(fontSize: 20)),
//           ),
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   String text = "Hello Divyanshi ";

//   void changeText() {
//     setState(() {
//       text = "You clicked me! ";
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Beautiful UI"),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: Center(
//         child: GestureDetector(
//           onTap: changeText,
//           child: Container(
//             height: 200,
//             width: 250,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(
//               gradient: const LinearGradient(
//                 colors: [Colors.blue, Colors.purple],
//               ),
//               borderRadius: BorderRadius.circular(20),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withAlpha(80),
//                   blurRadius: 10,
//                   offset: const Offset(5, 5),
//                 ),
//               ],
//             ),
//             child: Text(
//               text,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 22,
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: changeText,
//         child: const Icon(Icons.touch_app),
//       ),
//     );
//   }
// }
// import 'dart:async';
// import 'dart:math';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: SnakeGame(),
//     );
//   }
// }

// class SnakeGame extends StatefulWidget {
//   const SnakeGame({super.key});

//   @override
//   State<SnakeGame> createState() => _SnakeGameState();
// }

// enum Direction { up, down, left, right }

// class _SnakeGameState extends State<SnakeGame> {
//   static const int rowSize = 20;
//   static const int totalSquares = rowSize * rowSize;

//   List<int> snake = [45, 65, 85];
//   int food = 100;
//   Direction direction = Direction.down;
//   Timer? timer;

//   void startGame() {
//     timer = Timer.periodic(const Duration(milliseconds: 250), (timer) {
//       moveSnake();
//     });
//   }

//   void moveSnake() {
//     setState(() {
//       switch (direction) {
//         case Direction.down:
//           snake.add((snake.last + rowSize) % totalSquares);
//           break;
//         case Direction.up:
//           snake.add((snake.last - rowSize) % totalSquares);
//           break;
//         case Direction.right:
//           snake.add((snake.last + 1) % totalSquares);
//           break;
//         case Direction.left:
//           snake.add((snake.last - 1) % totalSquares);
//           break;
//       }

//       if (snake.last == food) {
//         food = Random().nextInt(totalSquares);
//       } else {
//         snake.removeAt(0);
//       }
//     });
//   }

//   void changeDirection(Direction newDirection) {
//     direction = newDirection;
//   }

//   Widget buildGrid() {
//     return GridView.builder(
//       itemCount: totalSquares,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: rowSize,
//       ),
//       itemBuilder: (context, index) {
//         if (snake.contains(index)) {
//           return Container(color: Colors.green);
//         } else if (index == food) {
//           return Container(color: Colors.red);
//         } else {
//           return Container(color: Colors.grey[200]);
//         }
//       },
//     );
//   }

//   Widget buildControls() {
//     return Column(
//       children: [
//         IconButton(
//           icon: const Icon(Icons.arrow_upward, size: 40),
//           onPressed: () => changeDirection(Direction.up),
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             IconButton(
//               icon: const Icon(Icons.arrow_back, size: 40),
//               onPressed: () => changeDirection(Direction.left),
//             ),
//             const SizedBox(width: 40),
//             IconButton(
//               icon: const Icon(Icons.arrow_forward, size: 40),
//               onPressed: () => changeDirection(Direction.right),
//             ),
//           ],
//         ),
//         IconButton(
//           icon: const Icon(Icons.arrow_downward, size: 40),
//           onPressed: () => changeDirection(Direction.down),
//         ),
//       ],
//     );
//   }

//   @override
//   void dispose() {
//     timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("🐍 Snake Game"),
//         backgroundColor: Colors.black,
//       ),
//       body: Column(
//         children: [
//           Expanded(child: buildGrid()),
//           ElevatedButton(onPressed: startGame, child: const Text("Start Game")),
//           const SizedBox(height: 10),
//           buildControls(),
//         ],
//       ),
//     );
//   }
// }
