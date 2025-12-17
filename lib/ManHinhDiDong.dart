import 'package:flutter/material.dart';

class Manhinhdidong extends StatelessWidget {
  const Manhinhdidong({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,


      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Icon(Icons.notifications_none, size: 26),
          SizedBox(width: 10),
          Icon(Icons.settings_outlined, size: 26),
          SizedBox(width: 10),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome,",
                style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Charlie",
                style: TextStyle(fontSize: 38, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 20),
              

              TextField(
                decoration: InputDecoration(
                  hintText: "Search places...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              const Text(
                "Saved Places",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1,
                  children: [
                    buildPlaceCard(
                      'https://images.unsplash.com/photo-1549693578-d683be217e58',
                      "Japan",
                    ),
                    buildPlaceCard(
                      'https://images.unsplash.com/photo-1502602898657-3e91760cbb34',
                      "Barcelona",
                    ),
                    buildPlaceCard(
                      'https://images.unsplash.com/photo-1528909514045-2fa4ac7a08ba',
                      "Budapest",
                    ),
                    buildPlaceCard(
                      'https://plus.unsplash.com/premium_photo-1675975706513-9daba0ec12a8?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                      "Rome",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPlaceCard(String imagePath, String title) {
  final bool isNetwork = imagePath.startsWith('http');

  return GestureDetector(
    onTap: () {},
    child: Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: isNetwork
              ? Image.network(
                  imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                )
              : Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
        ),

        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.black26,
          ),
        ),

        Positioned(
          left: 10,
          bottom: 10,
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              shadows: [
                Shadow(color: Colors.black, blurRadius: 6),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

}