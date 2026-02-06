import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:ui';
import 'package:kantorku/pages/profil_saya.dart';
import 'package:kantorku/pages/ubah_password.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>{
  //simulasi variabel dari API
  String? fotoUrl; //isinya null kalau belum ada foto, atau "link_foto.jpg" kalau ada
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // kolom untuk membagi area header dan konten
      body: Column(
        children: [
          _buildFixedHeader(), 
          //bagian menu
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(top: 25, bottom: 120, left: 25, right: 25),
              child: Column(
                children: [
                  _buildMenuItem(
                    icon: FontAwesomeIcons.user,
                    label: "Profil Saya",
                    iconBgColor: Colors.blue.shade50,
                    iconColor: Colors.blue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProfileSayaPage()),
                      );
                    },
                  ),
                  _buildMenuItem(
                    icon: FontAwesomeIcons.key,
                    label: "Ubah Password",
                    iconBgColor: Colors.blue.shade50,
                    iconColor: Colors.blue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const UbahPasswordPage()),
                      );
                    },
                  ),
                  _buildMenuItem(
                    icon: FontAwesomeIcons.signOut,
                    label: "Keluar Sesi",
                    iconBgColor: Colors.red.shade50,
                    iconColor: Colors.red,
                    isLogout: true,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return _popUpLogOut(context);
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

Widget _popUpLogOut(BuildContext context) {
  return Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
    elevation: 0,
    backgroundColor: Colors.transparent,
    child: Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, 
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(FontAwesomeIcons.circleExclamation, 
                 color: Colors.red.shade400, size: 40),
          ),
          const SizedBox(height: 25),
          const Text(
            "Konfirmasi Keluar",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "Apakah Anda yakin ingin keluar dari sesi ini?",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 30),
          
          // Tombol Aksi
          Row(
            children: [
              // Tombol Batal
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("BATAL", style: TextStyle(color: Colors.grey)),
                ),
              ),
              const SizedBox(width: 15),
              //tombol keluar
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginPage()),
                      );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
                        begin: Alignment(-1,-1), 
                        end: Alignment(0.5,0.9), 
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        "KELUAR",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    ),
  );
}

  Widget _buildFixedHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, bottom: 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment(-1,-1), 
            end: Alignment(0.5,0.9), 
          colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        children: [
      Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50), 
          image: (fotoUrl != null && fotoUrl!.isNotEmpty)
        ? DecorationImage(
            image: NetworkImage(fotoUrl!), // Ambil dari API
            fit: BoxFit.cover, 
          )
        : null, //kalau kosong, jangan pasang gambar dekorasi
      ),
      child: (fotoUrl != null && fotoUrl!.isNotEmpty)
      ? null
      : const Center(
          child: FaIcon(
            FontAwesomeIcons.solidCircleUser, 
            size: 100, 
            color: Colors.white,
          ),
        )
      ),
      
          const SizedBox(height: 15),
          const Text(
            "Kardiansyah",
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            "OPERATOR LAYANAN OPERASIONAL",
            style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required Color iconBgColor,
    required Color iconColor,
    bool isLogout = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: isLogout ? Colors.red.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(color: isLogout ? Colors.red.shade100 : Colors.grey.shade100),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: iconBgColor, borderRadius: BorderRadius.circular(12)),
          child: FaIcon(icon, color: iconColor),
        ),
        title: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isLogout ? Colors.red : Colors.black87,
          ),
        ),
        trailing: FaIcon(FontAwesomeIcons.angleRight, color: isLogout ? Colors.red : Colors.grey),
        
        onTap: onTap, 
      ),
    );
  }
}

//