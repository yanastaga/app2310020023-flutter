import 'package:flutter/material.dart';
import '../models/prestasi.dart';
import '../services/prestasi_service.dart';
import 'prestasi_add_view.dart';
import 'prestasi_edit_view.dart';
import 'prestasi_pdf_view.dart';

class PrestasiListView extends StatefulWidget {
  const PrestasiListView({super.key});

  @override
  State<PrestasiListView> createState() => _PrestasiListViewState();
}

class _PrestasiListViewState extends State<PrestasiListView> {
  late Future<List<Prestasi>> futurePrestasi;

  @override
  void initState() {
    super.initState();
    futurePrestasi = PrestasiService.getPrestasi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Prestasi'),
        actions: [
          // 🔹 EXPORT PDF
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PrestasiPdfView()),
              );
            },
          ),
          // 🔹 TAMBAH DATA
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PrestasiAddView()),
              );

              if (result == true) {
                setState(() {
                  futurePrestasi = PrestasiService.getPrestasi();
                });
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Prestasi>>(
        future: futurePrestasi,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Data prestasi kosong'));
          }

          final prestasiList = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: prestasiList.length,
            itemBuilder: (context, index) {
              final prestasi = prestasiList[index];

              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  title: Text(
                    prestasi.namaPrestasi,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('NIS: ${prestasi.nis}'),
                        const SizedBox(height: 6),
                        Text(
                          prestasi.keterangan,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ✏️ EDIT
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.indigo),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  PrestasiEditView(prestasi: prestasi),
                            ),
                          );

                          if (result == true) {
                            setState(() {
                              futurePrestasi = PrestasiService.getPrestasi();
                            });
                          }
                        },
                      ),
                      // 🗑️ DELETE
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          final confirm = await showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text('Hapus Data'),
                              content: const Text(
                                'Yakin ingin menghapus data ini?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text('Batal'),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text('Hapus'),
                                ),
                              ],
                            ),
                          );

                          if (confirm == true) {
                            await PrestasiService.deletePrestasi(prestasi.id!);
                            setState(() {
                              futurePrestasi = PrestasiService.getPrestasi();
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
