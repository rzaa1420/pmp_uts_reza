import 'package:flutter/material.dart';

class DetailActivityPage extends StatelessWidget {
  final String activityName;

  // Poin 5c: Parsing data melalui constructor
  DetailActivityPage({required this.activityName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Aktivitas'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Aktivitas Terpilih:",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              SizedBox(height: 10),
              // Poin 5b: Menampilkan Nama Aktivitas dengan style Theme
              Text(
                activityName,
                // Poin 7b: Menggunakan headlineMedium dari ThemeData
                style: Theme.of(context).textTheme.headlineMedium, 
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back),
                label: Text("Kembali"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).primaryColor,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}