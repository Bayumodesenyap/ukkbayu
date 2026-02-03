import 'package:flutter/material.dart';
import 'models.dart';

class HistoriPage extends StatelessWidget {
  final List<Pengaduan> daftarPengaduan;

  const HistoriPage({
    super.key,
    required this.daftarPengaduan,
  });

  Color _getPriorityColor(String prioritas) {
    switch (prioritas) {
      case 'Darurat':
        return Colors.red;
      case 'Tinggi':
        return Colors.orange;
      case 'Sedang':
        return Colors.amber;
      case 'Rendah':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Info
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Histori Pengaduan Anda',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[900],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Total Pengaduan: ${daftarPengaduan.length}',
                      style: TextStyle(fontSize: 14, color: Colors.blue[800]),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Daftar Pengaduan
            if (daftarPengaduan.isEmpty)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.folder_open,
                      size: 80,
                      color: Colors.grey[300],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Belum ada pengaduan',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: daftarPengaduan.length,
                itemBuilder: (context, index) {
                  final pengaduan = daftarPengaduan[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    elevation: 3,
                    child: ExpansionTile(
                      title: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Kode: ${pengaduan.kodeUnik}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  pengaduan.kategori,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: _getPriorityColor(pengaduan.prioritas),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              pengaduan.prioritas,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      subtitle: Text(
                        _formatTanggal(pengaduan.tanggal),
                        style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildDetailRow('Kode Unik', pengaduan.kodeUnik),
                              const SizedBox(height: 12),
                              _buildDetailRow('Nama Pelapor', pengaduan.nama),
                              const SizedBox(height: 12),
                              _buildDetailRow('Email', pengaduan.email),
                              const SizedBox(height: 12),
                              _buildDetailRow('No. HP', pengaduan.noHp),
                              const SizedBox(height: 12),
                              _buildDetailRow('Kategori', pengaduan.kategori),
                              const SizedBox(height: 12),
                              _buildDetailRow('Lokasi', pengaduan.lokasi),
                              const SizedBox(height: 12),
                              _buildDetailRow('Prioritas', pengaduan.prioritas),
                              const SizedBox(height: 12),
                              Text(
                                'Deskripsi:',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  pengaduan.deskripsi,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton.icon(
                                    icon: const Icon(Icons.copy),
                                    label: const Text('Salin Kode'),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              'Kode ${pengaduan.kodeUnik} disalin'),
                                          duration:
                                              const Duration(seconds: 2),
                                        ),
                                      );
                                    },
                                  ),
                                  ElevatedButton.icon(
                                    icon: const Icon(Icons.share),
                                    label: const Text('Bagikan'),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text('Fitur bagikan segera'),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 13),
          ),
        ),
      ],
    );
  }

  String _formatTanggal(DateTime tanggal) {
    final bulan = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${tanggal.day} ${bulan[tanggal.month - 1]} ${tanggal.year} '
        '${tanggal.hour.toString().padLeft(2, '0')}:${tanggal.minute.toString().padLeft(2, '0')}';
  }
}
