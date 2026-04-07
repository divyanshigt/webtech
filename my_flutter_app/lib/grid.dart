import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
        appBar: AppBar(title:Text("Grid View")),
        body:GridView(        //gridview.builder is more efficient than gridview because it only builds the widgets that are visible on the screen, while gridview builds all the widgets at once.
                              //gridview.count is a simpler way to create a grid view with a fixed number of columns, while gridview.builder allows you to create a grid view with a variable number of columns based on the available space.
                              //gridview.extent is a simpler way to create a grid view with a fixed maximum cross-axis extent, while gridview.builder allows you to create a grid view with a variable number of columns based on the available space.
          padding:EdgeInsets.all( 10),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 350,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
         children: [
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
            Image.asset('images/Baby Dragon.jpg', fit: BoxFit.cover),
         ],
         )
      )
    );
  }
}

