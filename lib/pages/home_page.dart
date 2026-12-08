import 'package:flutter/material.dart';

import '../models/mahasiswa_model.dart';
import '../services/mahasiswa_service.dart';
import '../theme/app_colors.dart';
import 'edit_data_page.dart';
import 'tambah_data_page.dart';

class HomePage extends StatefulWidget {
  final MahasiswaService? service;

  const HomePage({super.key, this.service});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final MahasiswaService _service;
  List<Mahasiswa> _listData = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? MahasiswaService();
    _getData();
  }

  Future<void> _getData() async {
    try {
      final data = await _service.getMahasiswa();
      if (!mounted) return;
      setState(() {
        _listData = data;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error _getData: $e');
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _hapusData(Mahasiswa item) async {
    if (item.npm.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        AppColors.buildSnackBar('NPM data tidak ditemukan', isError: true),
      );
      return;
    }

    final bool? konfirmasi = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.cardIvory,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: AppColors.borderTan.withValues(alpha: 0.8)),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.dangerWarm.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.dangerWarm,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Konfirmasi Hapus',
                  style: TextStyle(
                    color: AppColors.brownDark,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            'Yakin ingin menghapus data "${item.nama}" (${item.npm})?',
            style: const TextStyle(
              color: AppColors.brownPrimary,
              fontSize: 14.5,
              height: 1.4,
            ),
          ),
          actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.brownMuted,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Batal',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.dangerWarm,
                foregroundColor: AppColors.bgCream,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'Hapus',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );

    if (konfirmasi != true) return;

    try {
      final pesan = await _service.deleteMahasiswa(item.npm);
      if (!mounted) return;

      final isSuccess = pesan.toLowerCase() == 'sukses';
      ScaffoldMessenger.of(context)
          .showSnackBar(AppColors.buildSnackBar(pesan, isError: !isSuccess));

      if (isSuccess) {
        await _getData();
      }
    } catch (e) {
      debugPrint('Error _hapusData: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        AppColors.buildSnackBar(
          'Terjadi kesalahan koneksi saat menghapus',
          isError: true,
        ),
      );
    }
  }

  Future<void> _bukaTambahData() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => TambahDataPage(service: _service)),
    );
    if (result == true && mounted) {
      await _getData();
    }
  }

  Future<void> _bukaEditData(Mahasiswa item) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => EditDataPage(mahasiswa: item, service: _service),
      ),
    );
    if (result == true && mounted) {
      await _getData();
    }
  }

  Widget _buildHeaderBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 6, 18, 16),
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
              Icons.school_rounded,
              color: AppColors.bgCream,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Data Mahasiswa',
                  style: TextStyle(
                    color: AppColors.bgCream,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Kelola daftar mahasiswa secara rapi.',
                  style: TextStyle(color: Color(0xFFE6D7C3), fontSize: 12.5),
                ),
              ],
            ),
          ),
          if (!_isLoading)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.bgCream.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.bgCream.withValues(alpha: 0.25),
                ),
              ),
              child: Text(
                '${_listData.length} Data',
                style: const TextStyle(
                  color: AppColors.bgCream,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return RefreshIndicator(
      color: AppColors.brownPrimary,
      backgroundColor: AppColors.cardIvory,
      onRefresh: _getData,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            decoration: BoxDecoration(
              color: AppColors.cardIvory,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.borderTan.withValues(alpha: 0.75),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.brownDark.withValues(alpha: 0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: AppColors.inputCream,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.folder_open_rounded,
                    color: AppColors.brownPrimary,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Data kosong atau gagal dimuat',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.brownDark,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Tarik layar ke bawah untuk memuat ulang atau tekan tombol + di bawah.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.brownMuted,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMahasiswaCard(Mahasiswa item) {
    final inisial = item.nama.trim().isNotEmpty
        ? item.nama.trim()[0].toUpperCase()
        : '';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.cardIvory,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.borderTan.withValues(alpha: 0.8),
          width: 1.1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.brownDark.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => _bukaEditData(item),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.inputCream,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.borderTan),
                  ),
                  alignment: Alignment.center,
                  child: inisial.isNotEmpty
                      ? Text(
                          inisial,
                          style: const TextStyle(
                            color: AppColors.brownPrimary,
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      : const Icon(
                          Icons.person_rounded,
                          color: AppColors.brownPrimary,
                          size: 24,
                        ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.nama.isNotEmpty ? item.nama : '-',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.brownDark,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.inputCream,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.badge_outlined,
                              size: 13,
                              color: AppColors.brownPrimary,
                            ),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                item.npm.isNotEmpty ? item.npm : '-',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.brownPrimary,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (item.alamat.trim().isNotEmpty) ...[
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 13,
                              color: AppColors.brownMuted,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                item.alamat,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.brownMuted,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.inputCream,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          Icons.edit_rounded,
                          color: AppColors.brownPrimary,
                          size: 19,
                        ),
                        tooltip: 'Edit Data',
                        onPressed: () => _bukaEditData(item),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.dangerWarm.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: AppColors.dangerWarm,
                          size: 20,
                        ),
                        tooltip: 'Hapus Data',
                        onPressed: () => _hapusData(item),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
          'CRUD MOBILE',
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
      ),
      body: Column(
        children: [
          _buildHeaderBanner(),
          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.brownPrimary,
                    ),
                  )
                : _listData.isEmpty
                ? _buildEmptyState()
                : RefreshIndicator(
                    color: AppColors.brownPrimary,
                    backgroundColor: AppColors.cardIvory,
                    onRefresh: _getData,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(18, 2, 18, 88),
                      itemCount: _listData.length,
                      itemBuilder: (context, index) {
                        return _buildMahasiswaCard(_listData[index]);
                      },
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.brownPrimary,
        foregroundColor: AppColors.bgCream,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: _bukaTambahData,
        child: const Icon(Icons.add_rounded, size: 30),
      ),
    );
  }
}
