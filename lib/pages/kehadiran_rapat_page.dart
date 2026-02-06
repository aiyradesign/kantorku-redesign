import 'package:flutter/material.dart';
import 'package:signature/signature.dart';
import 'package:kantorku/models/agenda_models.dart'; 

class KehadiranRapatPage extends StatefulWidget {
  final AgendaModel agenda;
  const KehadiranRapatPage({super.key, required this.agenda});

  @override
  State<KehadiranRapatPage> createState() => _KehadiranRapatPageState();
}

class _KehadiranRapatPageState extends State<KehadiranRapatPage> {
  bool _isAgreed = true;
  bool _isDataValid = true;
  String? _gender;

  final SignatureController _signatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );

  @override
  void dispose() {
    _signatureController.dispose(); //dispose agar tidak memory leak
    super.dispose();
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, //user harus klik tombol untuk tutup
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                //icon 
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 80,
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  "BERHASIL!",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2731A1),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Kehadiran Anda telah berhasil dicatat ke dalam sistem.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 30),
                
                //tombol OK
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context); // Tutup Dialog
                    Navigator.pop(context); // Kembali ke Halaman Agenda
                  },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2731A1), Color(0xFFE32E2E)],
                          begin: Alignment(-1,-1), 
                          end: Alignment(0.5,0.9), 
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        "OKE",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Kehadiran Rapat", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //card detail rapat
            _buildMeetingDetailCard(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("DATA PESERTA", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2, color: Colors.blueGrey, fontSize: 12)),
                  const SizedBox(height: 15),
                  //form input
                  _buildCustomTextField("NIK/NIP", "3578152608900001", Icons.badge_outlined),
                  _buildCustomTextField("Nama Lengkap", "KARDIANSYAH", Icons.person_outline),
                  
                  //gender selection
                  _buildCustomTextField(
                    "Jenis Kelamin", 
                    "LAKI-LAKI", 
                    Icons.wc_outlined
                  ),
                  _buildCustomTextField("Instansi", "DINAS KOMUNIKASI DAN INFORMATIKA", Icons.business_outlined),
                  _buildCustomTextField("No. Telp", "+6285733935935", Icons.phone_android_outlined),

                  const SizedBox(height: 10),

                  //checkbox
                  _buildAgreementSection(),

                  const SizedBox(height: 15),

                  _buildSignatureSection(),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

 Widget _buildMeetingDetailCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 10))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.agenda.judul,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF2D3436)),
          ),
          const SizedBox(height: 15),
          const Divider(height: 1),
          const SizedBox(height: 15),
          // Tanggal bisa dibuat dinamis jika menambah field tanggal di AgendaModel
          _buildInfoRow(Icons.calendar_today_outlined, "Selasa, 30 Desember 2025"),
          //menggunakan data jam dari agenda yang diklik
          _buildInfoRow(Icons.access_time, widget.agenda.jam),
          //menggunakan data lokasi dari agenda yang diklik
          _buildInfoRow(Icons.location_on_outlined, widget.agenda.lokasi),
          _buildInfoRow(Icons.account_circle_outlined, "PIC: Sekretariat"),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.blue),
          const SizedBox(width: 10),
          Text(text, style: TextStyle(color: Colors.grey[700], fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildCustomTextField(String label, String value, IconData icon) {
    return Stack(
      clipBehavior: Clip.none, 
      children: [
        //kotak utama
        Container(
          margin: const EdgeInsets.only(bottom: 18, top: 8), 
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade300, width: 1.5),
          ),
          child: Row(
            children: [
              Icon(icon, size: 22, color: Colors.black87),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),

        // label melayang
        Positioned(
          top: 0, 
          left: 15,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            color: Colors.white, 
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _genderChip(String label, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() => _gender = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.red : Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildAgreementSection() {
    return Column(
      children: [
        //chekbox pertama
        Row(
          children: [
            Checkbox(
              value: _isAgreed, 
              activeColor: const Color(0xFFE32E2E),
              onChanged: (val) {
                setState(() {
                  _isAgreed = val!;
                });
              },
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            ),
            const Expanded(
              child: Text(
                "Data ini digunakan untuk TTD Resume Rapat", 
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87)
              ),
            ),
          ],
        ),

        //checkbox kedua tidak bisa diklik
        Row(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            Transform.scale(
              scale: 1.0,
              child: Checkbox(
                value: true, //dipaksa selalu true (checked)
                activeColor: const Color(0xFFE32E2E), 
                onChanged: (newValue){
                  setState(() {
                    _isDataValid = true; 
                  });
                }, 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  const Text(
                    "Data ini digunakan untuk TTD Daftar Hadir", 
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87)
                  ),
                  Text(
                    "Wajib, tidak dapat diubah.",
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600)
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

    Widget _buildSignatureSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text(
            "Tanda Tangan",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
        
        //area ttd
        Container(
          height: 250, 
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.red.shade900, width: 1.5),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Stack(
              children: [
                //kanvas buat ttd
                Signature(
                  controller: _signatureController,
                  height: 250,
                  backgroundColor: Colors.white,
                ),

                //tulisan instruksi (muncul pas kosong), pakai ValueListenableBuilder agar otomatis update saat coretan masuk
                ValueListenableBuilder(
                  valueListenable: _signatureController,
                  builder: (context, value, child) {
                    //mengecek apakah ada poin coretan di controller
                    return _signatureController.isEmpty
                        ? IgnorePointer( //biar teks tidak menghalangi sentuhan jari
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.gesture, color: Colors.grey.shade300, size: 40),
                                  const SizedBox(height: 10),
                                  const Text("Tandatangani di area ini", 
                                      style: TextStyle(color: Colors.grey, fontSize: 13)),
                                  const Text("• Gunakan jari/stylus", 
                                      style: TextStyle(color: Colors.grey, fontSize: 11)),
                                  const Text("• Undo untuk kembali", 
                                      style: TextStyle(color: Colors.grey, fontSize: 11)),
                                  const Text("• Hapus untuk ulang", 
                                      style: TextStyle(color: Colors.grey, fontSize: 11)),
                                ],
                              ),
                            ),
                          )
                        : const SizedBox.shrink(); //hilang kalau udah ada coretan
                  },
                ),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 20),

        //tombol undo dan hapus
        Row(
          children: [
            _buildSmallActionBtn(
              icon: Icons.undo,
              label: "Undo",
              color: Colors.blueGrey.shade50,
              textColor: Colors.blueGrey,
              onTap: () => _signatureController.undo(),
            ),
            const SizedBox(width: 15),
            _buildSmallActionBtn(
              icon: Icons.delete_outline,
              label: "Hapus",
              color: Colors.red.shade50,
              textColor: Colors.red,
              onTap: () => _signatureController.clear(),
            ),
          ],
        ),
        
        const SizedBox(height: 25),
        
        //text persetujuan 
        const Center(
          child: Text(
            "Dengan menekan Simpan, Anda menyetujui tanda tangan\ndan data dikirim ke server Kantorku.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ),

        const SizedBox(height: 15),

        //tombol simpan kehadiran
        _buildBigSubmitButton(),
      ],
    );
  }

  Widget _buildBigSubmitButton() {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF2731A1), Color(0xFFE32E2E)],
          begin: Alignment(-1,-1), 
          end: Alignment(0.5,0.9), 
        ),
      ),
      child: ElevatedButton(
        onPressed: () async {
          // Cek validasi
          if (_signatureController.isNotEmpty && _isAgreed && _isDataValid) {
            _showSuccessDialog(context); //pop up success
          } else {
            //alert kalau blm lengkap 
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Mohon lengkapi data dan tanda tangan!"),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: const Text(
          "SIMPAN KEHADIRAN",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }

  Widget _buildSmallActionBtn({
    required IconData icon,
    required String label,
    required Color color,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: textColor.withOpacity(0.1)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: textColor, size: 16),
              const SizedBox(width: 4),
              Text(label, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
  