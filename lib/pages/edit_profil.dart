import 'package:flutter/material.dart';
import 'profile_page.dart'; 

class EditProfilPage extends StatefulWidget {
  const EditProfilPage({super.key});

  @override
  State<EditProfilPage> createState() => _EditProfilPageState();
}

class _EditProfilPageState extends State<EditProfilPage> {
  // Controller untuk field yang bisa diedit
  final TextEditingController emailController = TextEditingController(text: "kardiansyah77@gmail.com"); //text masih dummy
  final TextEditingController teleponController = TextEditingController(text: "+6285733935935");
  final TextEditingController alamatController = TextEditingController(text: "Jl. Wonokromo No. 123, Surabaya");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(context),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                child: Column(
                  children: [
                    _buildProfileField("NIP", "3578152608900001", Icons.badge_outlined, canEdit: false),
                    _buildProfileField("Nama", "KARDIANSYAH", Icons.person_outline, canEdit: false),
                    _buildProfileField("Email", "", Icons.email_outlined, canEdit: true, controller: emailController),
                    _buildProfileField("Telepon", "", Icons.phone_android_outlined, canEdit: true, controller: teleponController),
                    _buildProfileField("Alamat", "", Icons.location_on_outlined, canEdit: true, controller: alamatController),
                    _buildProfileField("Status Pegawai", "Pegawai Tetap", Icons.work_outline, canEdit: false),
                    _buildProfileField("Instansi", "DINAS KOMUNIKASI DAN INFORMATIKA", Icons.business_outlined, canEdit: false),
                    _buildProfileField("Unit Kerja", "Bidang Infrastruktur", Icons.lan_outlined, canEdit: false),
                    const SizedBox(height: 24),
                    _buildBottomSaveButton(context),
                  ],
                ),
              )
            ],
          ),
      ),
    );
  }

  Widget _buildBottomSaveButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [ Color(0xFFE32E2E), Color(0xFF2731A1)],
            begin: Alignment(-1,-1), 
            end: Alignment(0.5,0.9), 
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2731A1).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Perubahan Profil Berhasil Disimpan!")),
          );
          Navigator.pop(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: const Text(
          "SIMPAN PERUBAHAN",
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

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 10, bottom: 25, left: 10, right: 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
            begin: Alignment(-1,-1), 
            end: Alignment(0.5,1), 
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              "Profil Saya",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 48), 
        ],
      ),
    );
  }


  Widget _buildProfileField(String label, String value, IconData icon, 
      {required bool canEdit, TextEditingController? controller}) {
    Color borderColor = canEdit ? Colors.blue.shade400 : Colors.grey;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 25, top: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: canEdit ? Colors.white : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: borderColor, width: 1.5),
          ),
          child: TextFormField(
            controller: canEdit ? controller : TextEditingController(text: value),
            enabled: canEdit, //read only jika false
            style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
            decoration: InputDecoration(
              icon: Icon(icon, color: Colors.black54, size: 22),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ),
        // floating label
        Positioned(
          top: 0,
          left: 15,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            color: Colors.white,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12, 
                color: borderColor, 
                fontWeight: FontWeight.bold
              ),
            ),
          ),
        ),
      ],
    );
  }
}