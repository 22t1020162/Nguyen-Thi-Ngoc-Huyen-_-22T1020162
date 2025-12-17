import 'package:flutter/material.dart';
class MyHomePlace extends StatelessWidget{
  const MyHomePlace({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(
        title: const Text(
          'Hoang mạc Sahara',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white, // màu nút back
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: mybody1());
  }

  Widget mybody1(){
    return Column(
      children: [
        block1(),
        block2(),
        block3(),
        block4()
      ],
    );
  }
  Widget block1(){
    var src = "https://plus.unsplash.com/premium_photo-1661962542692-4fe7a4ad6b54?q=80&w=871&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(src);
  }
  Widget block2(){
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hoang mac Sahara", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
              Text("Phia Bac", style: TextStyle(color: Colors.grey),),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star),
              Text("4.1"),
            ],
          )
        ],
      ),
    );
  }
  Widget block3(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          children: [
            Icon(Icons.phone),
            Text("Call")
          ],
        ),
        Column(
          children: [
            Icon(Icons.directions),
            Text("Route")
          ],
        ),
        Column(
          children: [
            Icon(Icons.share),
            Text("Share")
          ],
        )
      ],
    );
  }
  Widget block4(){
    var data = "The Sahara Desert is the world's largest hot desert, covering much of North Africa, known for its extreme heat, vast sand dunes (ergs), rocky plains (hamadas), and arid conditions with very little rainfall, despite once being a lush, green landscape millions of years ago. It's characterized by scorching temperatures, often over 30°C (86°F) with records reaching 58°C (136°F), and an extremely dry atmosphere, making it one of the planet's most challenging environments.";
    return Padding(padding: const EdgeInsets.all(25),child: Text(data),);
  }
}