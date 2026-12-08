import 'package:flutter/material.dart';

import '../models/mahasiswa_model.dart';
import '../services/mahasiswa_service.dart';
import '../theme/app_colors.dart';
import '../utils/mahasiswa_validator.dart';

class EditDataPage extends StatefulWidget {
  final Mahasiswa mahasiswa;
  final MahasiswaService? service;

  const EditDataPage({super.key, required this.mahasiswa, this.service});

  @override
  State<EditDataPage> createState() => _EditDataPageState();
}

class _EditDataPageState extends State<EditDataPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _idController;
  late final TextEditingController _npmController;
  late final TextEditingController _namaController;
  late final TextEditingController _alamatController;

  late final MahasiswaService _service;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? MahasiswaService();
    _idController = TextEditingController(text: widget.mahasiswa.id);
    _npmController = TextEditingController(text: widget.mahasiswa.npm);
    _namaController = TextEditingController(text: widget.mahasiswa.nama);
    _alamatController = TextEditingController(text: widget.mahasiswa.alamat);
  }

  @override
  void dispose() {
    _idController.dispose();
    _npmController.dispose();
    _namaController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  Future<void> _update() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      final berhasil = await _service.updateMahasiswa(
        id: _idController.text,
        npm: _npmController.text.trim(),
        nama: _namaController.text.trim(),
        alamat: _alamatController.text.trim(),
      );

      if (!mounted) return;
      setState(() => _isSubmitting = false);

      if (berhasil) {
        ScaffoldMessenger.of(context)
            .showSnackBar(AppColors.buildSnackBar('DATA BERHASIL UPDATE!'));
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          AppColors.buildSnackBar('DATA GAGAL UPDATE!', isError: true),
        );
      }
    } catch (e) {
      debugPrint('Error _update: $e');
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        AppColors.buildSnackBar('Terjadi kesalahan koneksi', isError: true),
      );
    }
  }

  InputDecoration _buildInputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.brownMuted, fontSize: 14),
      prefixIcon: Icon(icon, color: AppColors.brownPrimary, size: 20),
      filled: true,
      fillColor: AppColors.inputCream,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.borderTan),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.borderTan, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.brownPrimary, width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFB71C1C), width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFB71C1C), width: 1.8),
      ),
    );
  }

  Widget _buildFieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.brownDark,
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgCream,
      appBar: AppBar(
        title: const Text(
          'EDIT DATA',
          style: TextStyle(
            color: AppColors.brownDark,
            fontWeight: FontWeight.w700,
            fontSize: 18,
            letterSpacing: 1.1,
          ),
        ),
        backgroundColor: AppColors.bgCream,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.brownDark),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.brownDark, AppColors.brownPrimary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.brownDark.withValues(alpha: 0.18),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.bgCream.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.edit_note_rounded,
                          color: AppColors.bgCream,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Edit Data Mahasiswa',
                              style: TextStyle(
                                color: AppColors.bgCream,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Perbarui informasi NPM, nama, atau alamat mahasiswa.',
                              style: TextStyle(
                                color: Color(0xFFE6D7C3),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.cardIvory,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.borderTan.withValues(alpha: 0.7),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.brownDark.withValues(alpha: 0.06),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFieldLabel('NPM'),
                      TextFormField(
                        controller: _npmController,
                        cursorColor: AppColors.brownPrimary,
                        style: const TextStyle(
                          color: AppColors.brownDark,
                          fontSize: 14.5,
                        ),
                        decoration: _buildInputDecoration(
                          hint: 'NPM',
                          icon: Icons.badge_outlined,
                        ),
                        validator: MahasiswaValidator.validasiNpm,
                      ),
                      const SizedBox(height: 18),
                      _buildFieldLabel('Nama Lengkap'),
                      TextFormField(
                        controller: _namaController,
                        cursorColor: AppColors.brownPrimary,
                        style: const TextStyle(
                          color: AppColors.brownDark,
                          fontSize: 14.5,
                        ),
                        decoration: _buildInputDecoration(
                          hint: 'Nama',
                          icon: Icons.person_outline_rounded,
                        ),
                        validator: MahasiswaValidator.validasiNama,
                      ),
                      const SizedBox(height: 18),
                      _buildFieldLabel('Alamat'),
                      TextFormField(
                        controller: _alamatController,
                        cursorColor: AppColors.brownPrimary,
                        minLines: 2,
                        maxLines: 3,
                        style: const TextStyle(
                          color: AppColors.brownDark,
                          fontSize: 14.5,
                        ),
                        decoration: _buildInputDecoration(
                          hint: 'Alamat',
                          icon: Icons.location_on_outlined,
                        ),
                        validator: MahasiswaValidator.validasiAlamat,
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brownPrimary,
                            foregroundColor: AppColors.bgCream,
                            elevation: 3,
                            shadowColor: AppColors.brownDark.withValues(
                              alpha: 0.3,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: _isSubmitting ? null : _update,
                          icon: _isSubmitting
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.bgCream,
                                  ),
                                )
                              : const Icon(Icons.update_rounded, size: 20),
                          label: Text(
                            _isSubmitting ? 'MEMPERBARUI...' : 'UPDATE',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
