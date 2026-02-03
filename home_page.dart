import 'package:flutter/material.dart';
import 'pengaduan.dart';
import 'histori.dart';
import 'models.dart';
import 'storage_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Pengaduan> daftarPengaduan = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPengaduan();
  }

  Future<void> _loadPengaduan() async {
    final data = await StorageService.loadPengaduan();
    setState(() {
      daftarPengaduan = data;
      isLoading = false;
    });
  }

  void _tambahPengaduan(Pengaduan pengaduan) {
    setState(() {
      daftarPengaduan.add(pengaduan);
    });
    // Simpan ke storage
    StorageService.savePengaduan(daftarPengaduan);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Sarana Pengaduan Sekolah'),
          backgroundColor: Colors.blueAccent,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Logout',
              onPressed: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  '/',
                  (route) => false,
                );
              },
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.edit),
                text: 'Buat Pengaduan',
              ),
              Tab(
                icon: Icon(Icons.history),
                text: 'Histori Pengaduan',
              ),
            ],
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Buat Pengaduan
            PengaduanPage(
              onPengaduanSubmit: _tambahPengaduan,
            ),
            // Tab 2: Histori Pengaduan
            HistoriPage(
              daftarPengaduan: daftarPengaduan,
            ),
          ],
        ),
      ),
    );
  }
}
