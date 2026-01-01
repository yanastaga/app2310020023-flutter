import 'package:flutter/material.dart';
import '../models/eskul.dart';
import '../services/eskul_service.dart';
import 'eskul_add_view.dart';
import 'eskul_edit_view.dart';
import 'eskul_pdf_view.dart';

class EskulListView extends StatefulWidget {
  const EskulListView({super.key});

  @override
  State<EskulListView> createState() => _EskulListViewState();
}

class _EskulListViewState extends State<EskulListView> {
  late Future<List<Eskul>> futureEskul;

  @override
  void initState() {
    super.initState();
    futureEskul = EskulService.getEskul();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Eskul'),
        actions: [
          // 🔹 EXPORT PDF
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EskulPdfView()),
              );
            },
          ),
          // 🔹 TAMBAH DATA
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EskulAddView()),
              );

              if (result == true) {
                setState(() {
                  futureEskul = EskulService.getEskul();
                });
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Eskul>>(
        future: futureEskul,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Data eskul kosong'));
          }

          final eskulList = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: eskulList.length,
            itemBuilder: (context, index) {
              final eskul = eskulList[index];

              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  title: Text(
                    eskul.namaEskul,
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
                        Text('NIS: ${eskul.nis}'),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Chip(
                              label: Text('Nilai ${eskul.nilai}'),
                              backgroundColor: Colors.indigo.withOpacity(0.1),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              eskul.keterangan,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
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
                              builder: (_) => EskulEditView(eskul: eskul),
                            ),
                          );

                          if (result == true) {
                            setState(() {
                              futureEskul = EskulService.getEskul();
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
                            await EskulService.deleteEskul(eskul.id!);
                            setState(() {
                              futureEskul = EskulService.getEskul();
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
