import 'package:flutter/material.dart';
import '../models/eskul.dart';
import '../services/eskul_service.dart';

class EskulAddView extends StatefulWidget {
  const EskulAddView({super.key});

  @override
  State<EskulAddView> createState() => _EskulAddViewState();
}

class _EskulAddViewState extends State<EskulAddView> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController idEskulController = TextEditingController();
  final TextEditingController nisController = TextEditingController();
  final TextEditingController namaEskulController = TextEditingController();
  final TextEditingController nilaiController = TextEditingController();
  final TextEditingController keteranganController = TextEditingController();

  void simpanData() async {
    if (_formKey.currentState!.validate()) {
      Eskul eskul = Eskul(
        idEskul: idEskulController.text,
        nis: nisController.text,
        namaEskul: namaEskulController.text,
        nilai: nilaiController.text,
        keterangan: keteranganController.text,
      );

      bool success = await EskulService.addEskul(eskul);

      if (success) {
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Gagal menyimpan data')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Eskul')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: idEskulController,
                decoration: const InputDecoration(labelText: 'ID Eskul'),
                validator: (value) =>
                    value!.isEmpty ? 'ID Eskul wajib diisi' : null,
              ),
              TextFormField(
                controller: nisController,
                decoration: const InputDecoration(labelText: 'NIS'),
                validator: (value) => value!.isEmpty ? 'NIS wajib diisi' : null,
              ),
              TextFormField(
                controller: namaEskulController,
                decoration: const InputDecoration(labelText: 'Nama Eskul'),
                validator: (value) =>
                    value!.isEmpty ? 'Nama Eskul wajib diisi' : null,
              ),
              TextFormField(
                controller: nilaiController,
                decoration: const InputDecoration(labelText: 'Nilai'),
                validator: (value) =>
                    value!.isEmpty ? 'Nilai wajib diisi' : null,
              ),
              TextFormField(
                controller: keteranganController,
                decoration: const InputDecoration(labelText: 'Keterangan'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: simpanData,
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
