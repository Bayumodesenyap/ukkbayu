import 'package:flutter/material.dart';
import 'models.dart';

class PengaduanPage extends StatefulWidget {
  final Function(Pengaduan)? onPengaduanSubmit;

  const PengaduanPage({
    super.key,
    this.onPengaduanSubmit,
  });

  @override
  _PengaduanPageState createState() => _PengaduanPageState();
}

class _PengaduanPageState extends State<PengaduanPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _noHpController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();

  String _kategoriPilihan = 'Kerusakan Fisik';
  String _lokasiPilihan = 'Ruang Kelas';
  String _prioritasPilihan = 'Sedang';

  final List<String> kategoriPengaduan = [
    'Kerusakan Fisik',
    'Lingkungan',
    'Fasilitas',
    'Masalah Administratif'
  ];

  final Map<String, List<String>> lokasiByKategori = {
    'Kerusakan Fisik': [
      'Ruang Kelas',
      'Toilet',
      'Meja & Kursi',
      'Pintu & Jendela',
      'Dinding & Lantai',
      'Atap',
      'Lainnya'
    ],
    'Lingkungan': [
      'Debu',
      'Bising',
      'Pencahayaan',
      'Ventilasi',
      'Kebersihan Umum',
      'Lainnya'
    ],
    'Fasilitas': [
      'Listrik',
      'Air Bersih',
      'Saluran Air',
      'Tempat Sampah',
      'Area Bermain',
      'Perpustakaan',
      'Lab Komputer',
      'Lainnya'
    ],
    'Masalah Administratif': [
      'Pungutan Tidak Jelas',
      'Kebijakan Sekolah',
      'Disiplin',
      'Akademik',
      'Lainnya'
    ]
  };

  final List<String> prioritasLaporan = ['Rendah', 'Sedang', 'Tinggi', 'Darurat'];

  void _submitPengaduan() {
    if (_namaController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _noHpController.text.isEmpty ||
        _deskripsiController.text.isEmpty) {
      _showError('Semua field harus diisi');
      return;
    }

    if (!_emailController.text.contains('@')) {
      _showError('Format email tidak valid');
      return;
    }

    if (_noHpController.text.length < 10) {
      _showError('Nomor HP minimal 10 digit');
      return;
    }

    // Generate kode unik
    String kodeUnik = Pengaduan.generateKodeUnik();

    // Buat objek pengaduan
    Pengaduan pengaduan = Pengaduan(
      kodeUnik: kodeUnik,
      nama: _namaController.text,
      email: _emailController.text,
      noHp: _noHpController.text,
      kategori: _kategoriPilihan,
      lokasi: _lokasiPilihan,
      prioritas: _prioritasPilihan,
      deskripsi: _deskripsiController.text,
      tanggal: DateTime.now(),
    );

    // Panggil callback untuk menyimpan ke histori
    if (widget.onPengaduanSubmit != null) {
      widget.onPengaduanSubmit!(pengaduan);
    }

    _showSuccess(
      'Pengaduan Anda telah diterima!\n\n'
      'Kode Unik: $kodeUnik\n'
      'Nama: ${_namaController.text}\n'
      'Kategori: $_kategoriPilihan\n'
      'Lokasi: $_lokasiPilihan\n'
      'Prioritas: $_prioritasPilihan\n\n'
      'Simpan kode unik ini untuk melacak pengaduan Anda. '
      'Pengaduan akan diproses oleh Dinas Pendidikan. '
      'Anda akan menerima notifikasi melalui email dan SMS.',
    );

    // Reset form
    _namaController.clear();
    _emailController.clear();
    _noHpController.clear();
    _deskripsiController.clear();
    setState(() {
      _kategoriPilihan = 'Kerusakan Fisik';
      _lokasiPilihan = 'Ruang Kelas';
      _prioritasPilihan = 'Sedang';
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _showSuccess(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Pengaduan Berhasil Dikirim'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.onPengaduanSubmit != null
          ? null
          : AppBar(
              title: Text('Sarana Pengaduan Sekolah'),
              backgroundColor: Colors.blueAccent,
              leading: IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Info
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Lapor Sarana & Prasarana Sekolah',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[900],
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Laporkan masalah kerusakan fisik, lingkungan, fasilitas, '
                      'atau masalah administratif. Laporan Anda akan disampaikan ke '
                      'Dinas Pendidikan melalui portal SP4N-LAPOR!',
                      style: TextStyle(fontSize: 13, color: Colors.blue[800]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),

            // Form Field
            Text(
              'Data Pelapor',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),

            // Nama
            TextField(
              controller: _namaController,
              decoration: InputDecoration(
                labelText: 'Nama Lengkap',
                hintText: 'Masukkan nama Anda',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 12),

            // Email
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'contoh@email.com',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 12),

            // Nomor HP
            TextField(
              controller: _noHpController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Nomor HP',
                hintText: '08xxxxxxxxxx',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 24),

            // Kategori Pengaduan
            Text(
              'Detail Pengaduan',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),

            Card(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButton<String>(
                  value: _kategoriPilihan,
                  isExpanded: true,
                  underline: SizedBox(),
                  items: kategoriPengaduan.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _kategoriPilihan = newValue ?? 'Kerusakan Fisik';
                      _lokasiPilihan =
                          lokasiByKategori[_kategoriPilihan]![0];
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 12),

            // Lokasi
            Card(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButton<String>(
                  value: _lokasiPilihan,
                  isExpanded: true,
                  underline: SizedBox(),
                  items: (lokasiByKategori[_kategoriPilihan] ?? [])
                      .map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _lokasiPilihan = newValue ?? '';
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 12),

            // Prioritas
            Card(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButton<String>(
                  value: _prioritasPilihan,
                  isExpanded: true,
                  underline: SizedBox(),
                  items: prioritasLaporan.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Wrap(
                        children: [
                          _getPriorityIcon(value),
                          SizedBox(width: 8),
                          Text(value),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _prioritasPilihan = newValue ?? 'Sedang';
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 12),

            // Deskripsi
            TextField(
              controller: _deskripsiController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Deskripsi Masalah',
                hintText: 'Jelaskan masalah secara detail...',
                prefixIcon: Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Icon(Icons.description),
                ),
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 24),

            // Info Saluran Pengaduan
            _buildInfoPengaduan(),
            SizedBox(height: 24),

            // Tombol Submit
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _submitPengaduan,
                icon: Icon(Icons.send),
                label: Text('Kirim Pengaduan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            if (widget.onPengaduanSubmit == null) ...[
              SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back),
                  label: Text('Kembali'),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _getPriorityIcon(String priority) {
    switch (priority) {
      case 'Rendah':
        return Icon(Icons.arrow_downward, color: Colors.green, size: 18);
      case 'Sedang':
        return Icon(Icons.pause, color: Colors.orange, size: 18);
      case 'Tinggi':
        return Icon(Icons.arrow_upward, color: Colors.orange, size: 18);
      case 'Darurat':
        return Icon(Icons.error, color: Colors.red, size: 18);
      default:
        return SizedBox();
    }
  }

  Widget _buildInfoPengaduan() {
    return ExpansionTile(
      title: Text(
        'ℹ️ Saluran Pengaduan Resmi',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      children: [
        Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildChannelInfo(
                'SP4N-LAPOR!',
                'Portal pengaduan pemerintah',
                'https://www.lapor.go.id',
              ),
              SizedBox(height: 12),
              _buildChannelInfo(
                'Revitalisasi',
                'Platform Kemendikbud untuk usulan sarana',
                'https://revitalisasi.kemdikbud.go.id',
              ),
              SizedBox(height: 12),
              _buildChannelInfo(
                'Dinas Pendidikan',
                'Hubungi Dinas Pendidikan setempat',
                'Sesuai dengan lokasi sekolah Anda',
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber[300]!),
                ),
                child: Text(
                  '⚠️ Pengaduan darurat atau kerusakan yang berbahaya '
                  'segera hubungi kepala sekolah atau petugas terdekat.',
                  style: TextStyle(fontSize: 12, color: Colors.amber[900]),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChannelInfo(String title, String description, String info) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue[900]),
          ),
          SizedBox(height: 4),
          Text(
            description,
            style: TextStyle(fontSize: 12, color: Colors.blue[700]),
          ),
          SizedBox(height: 4),
          Text(
            info,
            style: TextStyle(
              fontSize: 11,
              color: Colors.blue[600],
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _noHpController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }
}
