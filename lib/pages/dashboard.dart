import 'package:flutter/material.dart';
import 'package:revisi_uts/pages/profil.dart';

class DasboardPage extends StatefulWidget {
  const DasboardPage({super.key});

  @override
  State<DasboardPage> createState() => _DasboardPageState();
}

class _DasboardPageState extends State<DasboardPage> {
  int _selectedIndex = 0;
  

  void _onItemTapped(int index) {
    if (index == 0) {
      if (_selectedIndex == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Halaman beranda direload')),
        );
        return;
      } else {
        setState(() {
          _selectedIndex = 0;
        });
        return;
      }
    }

    setState(() {
      _selectedIndex = index;
    });

    if (index == 1) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          String searchQuery = '';
          return Theme(
            data: Theme.of(context).copyWith(
              dialogBackgroundColor: Colors.blue.shade50,
              colorScheme: ColorScheme.fromSwatch().copyWith(
                primary: Colors.blueAccent,
                secondary: Colors.white,
              ),
            ),
            child: AlertDialog(
              title: const Text(
                "Cari Data",
                style: TextStyle(color: Colors.blueAccent),
              ),
              content: TextField(
                decoration: InputDecoration(
                  hintText: "Masukkan kata kunci...",
                  hintStyle: const TextStyle(color: Colors.grey),
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Colors.blueAccent,
                  ),
                ),
                onChanged: (value) {
                  searchQuery = value;
                },
              ),
              actions: [
                TextButton(
                  child: const Text("Batal"),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Cari"),
                  onPressed: () {
                    Navigator.of(context).pop();
                    print("Mencari: $searchQuery");
                  },
                ),
              ],
            ),
          );
        },
      );
      } else if (index == 2) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProfilePage()),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Image.asset('images/logo1.png', fit: BoxFit.contain, height: 55),
            const SizedBox(width: 8),
            const Text("Halo Adim", style: TextStyle(color: Colors.white)),
          ],
        ),
        actions: const [
          Icon(Icons.notifications, color: Colors.white),
          SizedBox(width: 16),
        ],
        backgroundColor: const Color.fromARGB(255, 91, 159, 236),
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(0),
              ),
              Image.asset(
                "images/banner.png",
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 91, 159, 236),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Cari"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}
