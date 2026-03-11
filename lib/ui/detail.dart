import 'package:flutter/material.dart';
import 'package:kuis_123230130_d/models/data.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.model});
  final MenuModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Image.network(
              model.image,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    model.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    'Deskripsi:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    model.desc,
                    style: const TextStyle(fontSize: 16, color: Colors.indigo),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Last Review:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    model.lastReview,
                    style: const TextStyle(fontSize: 16, color: Colors.indigo),
                  ),
                  SizedBox(height: 20),

                  TextField(
                    
                    style: TextStyle(color: Colors.indigo),
                    decoration: InputDecoration(
                      labelText: "Review",
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.indigo),
                      ),
                      
                      labelStyle: TextStyle(color: Colors.indigo),
                    ),
                  ),
                  SizedBox(height: 30),

              
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
