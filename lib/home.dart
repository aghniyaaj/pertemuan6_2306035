import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page", 
        style: TextStyle(
          color: Colors.black,
          fontSize: 20
          ),
          ),
        backgroundColor: const Color.fromARGB(255, 198, 50, 50)
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(16),
          child: Text(
            "Selamat Datang $username!, Anda berhasil login ke halaman home!"
          ),
        )
      ),
    );
  }
}