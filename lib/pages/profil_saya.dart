import 'package:flutter/material.dart';
import 'edit_profil.dart'; 
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ProfileSayaPage extends StatelessWidget {
  const ProfileSayaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(25, 30, 25, 30),
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  _buildReadOnlyField("NIP", "3578152608900001", FontAwesomeIcons.solidIdBadge),
                  _buildReadOnlyField("Nama", "KARDIANSYAH", FontAwesomeIcons.solidUser),
                  _buildReadOnlyField("Email", "kardiansyah77@gmail.com", FontAwesomeIcons.solidEnvelope),
                  _buildReadOnlyField("Telepon", "+6285733935935", FontAwesomeIcons.mobilePhone),
                  _buildReadOnlyField("Alamat", "Jl. Wonokromo No. 123, Surabaya", FontAwesomeIcons.locationDot),
                  _buildReadOnlyField("Status Pegawai", "Pegawai Tetap", FontAwesomeIcons.briefcase),
                  _buildReadOnlyField("Instansi", "DINAS KOMUNIKASI DAN INFORMATIKA", FontAwesomeIcons.solidBuilding),
                  _buildReadOnlyField("Unit Kerja", "Bidang Infrastruktur", FontAwesomeIcons.sitemap),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 10, bottom: 25, left: 10, right: 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
            begin: Alignment(-1,-1), 
            end: Alignment(0.5,0.9), 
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
            child: Text("Profil Saya", textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          //tombol edit
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfilPage()));
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              child: FaIcon(FontAwesomeIcons.penToSquare, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadOnlyField(String label, String value, IconData icon) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 25, top: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.blue.shade200, width: 1.5), 
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.black54, size: 22),
              const SizedBox(width: 12),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
            ],
          ),
        ),
        Positioned(
          top: 0, left: 15,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            color: Colors.white,
            child: Text(label, style: TextStyle(fontSize: 12, color: Colors.blue.shade400, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}