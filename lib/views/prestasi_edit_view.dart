import 'package:flutter/material.dart';
import '../models/prestasi.dart';
import '../services/prestasi_service.dart';

class PrestasiEditView extends StatefulWidget {
  final Prestasi prestasi;

  const PrestasiEditView({super.key, required this.prestasi});

  @override
  State<PrestasiEditView> createState() => _PrestasiEditViewState();
}

class _PrestasiEditViewState extends State<PrestasiEditView> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController idPrestasiController;
  late TextEditingController nisController;
  late TextEditingController namaPrestasiController;
  late TextEditingController keteranganController;

  @override
  void initState() {
    super.initState();
    idPrestasiController = TextEditingController(
      text: widget.prestasi.idPrestasi,
    );
    nisController = TextEditingController(text: widget.prestasi.nis);
    namaPrestasiController = TextEditingController(
      text: widget.prestasi.namaPrestasi,
    );
    keteranganController = TextEditingController(
      text: widget.prestasi.keterangan,
    );
  }

  void updateData() async {
    if (_formKey.currentState!.validate()) {
      Prestasi prestasiBaru = Prestasi(
        idPrestasi: idPrestasiController.text,
        nis: nisController.text,
        namaPrestasi: namaPrestasiController.text,
        keterangan: keteranganController.text,
      );

      bool success = await PrestasiService.updatePrestasi(
        widget.prestasi.id!,
        prestasiBaru,
      );

      if (success) {
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal mengupdate data prestasi')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Prestasi')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _inputField(
                controller: idPrestasiController,
                label: 'ID Prestasi',
              ),
              _inputField(controller: nisController, label: 'NIS'),
              _inputField(
                controller: namaPrestasiController,
                label: 'Nama Prestasi',
              ),
              _inputField(
                controller: keteranganController,
                label: 'Keterangan',
                isRequired: false,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: updateData,
                child: const Text('Update Data'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    bool isRequired = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        validator: isRequired
            ? (value) => value!.isEmpty ? '$label wajib diisi' : null
            : null,
      ),
    );
  }
}
