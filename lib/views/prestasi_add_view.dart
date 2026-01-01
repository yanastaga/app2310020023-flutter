import 'package:flutter/material.dart';
import '../models/prestasi.dart';
import '../services/prestasi_service.dart';

class PrestasiAddView extends StatefulWidget {
  const PrestasiAddView({super.key});

  @override
  State<PrestasiAddView> createState() => _PrestasiAddViewState();
}

class _PrestasiAddViewState extends State<PrestasiAddView> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController idPrestasiController = TextEditingController();
  final TextEditingController nisController = TextEditingController();
  final TextEditingController namaPrestasiController = TextEditingController();
  final TextEditingController keteranganController = TextEditingController();

  void simpanData() async {
    if (_formKey.currentState!.validate()) {
      Prestasi prestasi = Prestasi(
        idPrestasi: idPrestasiController.text,
        nis: nisController.text,
        namaPrestasi: namaPrestasiController.text,
        keterangan: keteranganController.text,
      );

      bool success = await PrestasiService.addPrestasi(prestasi);

      if (success) {
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal menyimpan data prestasi')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Prestasi')),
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
                onPressed: simpanData,
                child: const Text('Simpan Data'),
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
