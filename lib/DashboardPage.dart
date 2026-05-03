import 'package:flutter/material.dart';
import 'DetailPage.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Poin 3a: Minimal 5 data awal dummy
  List<String> activities = [
    'Belajar Flutter',
    'Olahraga',
    'Membaca Buku',
    'Coding Kotlin',
    'Review Materi Kuliah',
  ];

  final TextEditingController _activityController = TextEditingController();

  // Poin 4d & 4e: Fungsi tambah data menggunakan setState()
  void _addActivity() {
    if (_activityController.text.isNotEmpty) {
      setState(() {
        activities.add(_activityController.text);
      });
      _activityController.clear();
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    final String username = args['username']!;

    // Poin 6b: Pengaturan width yang fleksibel menggunakan MediaQuery
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard - $username'),
        // Menggunakan warna dari theme untuk konsistensi
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Daftar Aktivitas",
              // Poin 7b: Menggunakan style text dari ThemeData
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            // Poin 3c: Menggunakan ListView
            child: ListView.builder(
              itemCount: activities.length,
              itemBuilder: (context, index) {
                return Center(
                  child: Container(
                    width: screenWidth * 0.95, // Poin 6: Tampilan responsive
                    // Poin 3c: Menggunakan Card
                    child: Card(
                      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: Icon(
                          Icons.event_note,
                          color: Theme.of(context).primaryColor,
                        ),
                        title: Text(
                          activities[index],
                          // Poin 7b: Menggunakan style text dari ThemeData
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Colors.grey,
                        ),
                        onTap: () {
                          // Poin 5a: Navigasi ke halaman detail
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailActivityPage(
                                activityName: activities[index],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      // Poin 4a: Tombol Tambah (+)
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddForm(),
        backgroundColor: Theme.of(context).primaryColor,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // Poin 4b & 4c: Form sederhana untuk input nama aktivitas
  void _showAddForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Tambah Tugas Baru",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 15),
            TextField(
              controller: _activityController,
              cursorColor: Colors.blueAccent,
              decoration: InputDecoration(
                labelStyle: Theme.of(context).textTheme.bodyLarge,
                labelText: 'Nama Aktivitas',
                hintText: 'Contoh: Belajar UI Design',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Theme.of(context).primaryColor,
                    width: 2,
                  ),
                ),
                prefixIcon: Icon(Icons.edit),
              ),
            ),
            SizedBox(height: 20),
            // Poin 4c: Tombol simpan
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: _addActivity,
              child: Text('Simpan Aktivitas'),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
