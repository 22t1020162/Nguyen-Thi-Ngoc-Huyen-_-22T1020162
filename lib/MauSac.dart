import 'dart:math';
import 'package:flutter/material.dart';

class ChangeColorApp extends StatefulWidget{
  const ChangeColorApp({super.key});

  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

class _ChangeColorAppState extends State<ChangeColorApp>{
  Color bgColor = Colors.black;
  List<Color> lsColor = [
    Colors.red,
    Colors.yellow,
    Colors.blue,
    Colors.pink,
    Colors.teal,
    Colors.cyan
  ];
  @override
  void initState(){
    //TODO: implement iniState
    super.initState();
    bgColor = Colors.pink;
  }
  void _ChangeRandomColor(){
    setState(() {
      var random = Random();
      bgColor = lsColor[random.nextInt(lsColor.length)];
    });
  }
  
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ứng dụng Đổi màu nền',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white, // màu nút back
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
      ),
        //title: Text("Ứng dụng Đổi màu nền"),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: bgColor
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Màu hiện tại",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12), //tao khoang cach
            ElevatedButton(
              onPressed: _ChangeRandomColor,
              child: const Text("Đổi màu"),
            ),
          ],
        ),

      ),
    );
  }
}