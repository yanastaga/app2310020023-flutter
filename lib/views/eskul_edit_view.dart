import 'package:flutter/material.dart';
import '../models/eskul.dart';
import '../services/eskul_service.dart';

class EskulEditView extends StatefulWidget {
  final Eskul eskul;

  const EskulEditView({super.key, required this.eskul});

  @override
  State<EskulEditView> createState() => _EskulEditViewState();
}

class _EskulEditViewState extends State<EskulEditView> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController idEskulController;
  late TextEditingController nisController;
  late TextEditingController namaEskulController;
  late TextEditingController nilaiController;
  late TextEditingController keteranganController;

  @override
  void initState() {
    super.initState();
    idEskulController = TextEditingController(text: widget.eskul.idEskul);
    nisController = TextEditingController(text: widget.eskul.nis);
    namaEskulController = TextEditingController(text: widget.eskul.namaEskul);
    nilaiController = TextEditingController(text: widget.eskul.nilai);
    keteranganController = TextEditingController(text: widget.eskul.keterangan);
  }

  void updateData() async {
    if (_formKey.currentState!.validate()) {
      Eskul eskulBaru = Eskul(
        idEskul: idEskulController.text,
        nis: nisController.text,
        namaEskul: namaEskulController.text,
        nilai: nilaiController.text,
        keterangan: keteranganController.text,
      );

      bool success = await EskulService.updateEskul(
        widget.eskul.id!,
        eskulBaru,
      );

      if (success) {
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Eskul')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: idEskulController,
                decoration: const InputDecoration(labelText: 'ID Eskul'),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: nisController,
                decoration: const InputDecoration(labelText: 'NIS'),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: namaEskulController,
                decoration: const InputDecoration(labelText: 'Nama Eskul'),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: nilaiController,
                decoration: const InputDecoration(labelText: 'Nilai'),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: keteranganController,
                decoration: const InputDecoration(labelText: 'Keterangan'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: updateData,
                child: const Text('Update'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
