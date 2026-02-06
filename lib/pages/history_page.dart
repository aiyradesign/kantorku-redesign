import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:ui';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HistoryPage extends StatefulWidget {
  //terima data dari MainWrapper
  final List<Map<String, dynamic>> historyData;
  const HistoryPage({super.key, required this.historyData});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  void _prosesAbsensi() {
    DateTime now = DateTime.now();
    String jam = DateFormat.Hms('HH:mm:ss').format(now);
    String tanggal = DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(now);

    setState(() {
      //mengecek hari ini udah ada absen masuk atau belum
      bool sudahMasuk = widget.historyData.any((item) => item['tanggal'] == tanggal && item['isMasuk'] == true);
      if (!sudahMasuk) {
        //kalo belum ada absen sama sekali hari ini berarti masuk
        widget.historyData.insert(0, {
          'tanggal': tanggal,
          'jam': jam,
          'isMasuk': true,
        });
      } else {
        //kalo sudah pernah masuk berarti pulang
        widget.historyData.insert(0, {
          'tanggal': tanggal,
          'jam': jam,
          'isMasuk': false,
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: widget.historyData.isEmpty 
              ? _buildEmptyState()
              : ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
                  itemCount: widget.historyData.length,
                  itemBuilder: (context, index) {
                    return _buildHistoryCard(widget.historyData[index]);
                  },
                  
                ),
          ),
        ],
      ),
    );
  }

  //kalo belum pernah absen
  Widget _buildEmptyState(){
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: Column(
        children: [
          Container(
          width: double.infinity,
          padding: EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
            border: Border.all(color: Colors.grey.shade100),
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
                  child: FaIcon(
                  FontAwesomeIcons.solidCalendarMinus, 
                  size: 60, 
                  color: Colors.red.shade400
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'History presensi kosong',
                  style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3436),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Anda belum pernah melakukan presensi',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade500,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 25),
            ],
          )
          )
      ],)
    );
  }
  
 Widget _buildHeader() {
  DateTime now = DateTime.now();
  String formattedDate = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(now).toUpperCase();

  return Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
            begin: Alignment(-1,-1), 
            end: Alignment(0.5,0.9), 
      ),
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
    ),
    child: Column(
      children: [
        const Text(
          'RINGKASAN RIWAYAT',
          style: TextStyle(
            color: Colors.white60,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Halo, Kardiansyah',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),

        Row(
          children: [
            _buildQuickStatCard(
              icon: FontAwesomeIcons.rightToBracket,
              label: 'MASUK',
              //ambil jam masuk terakhir jika ada
              value: widget.historyData.any((e) => e['isMasuk']) 
                  ? widget.historyData.firstWhere((e) => e['isMasuk'])['jam']
                  : '--:--:--',
              color: widget.historyData.any((e) => e['isMasuk']) 
              ? Colors.greenAccent 
              : Colors.grey.shade400,
            ),
            const SizedBox(width: 15),
            _buildQuickStatCard(
              icon: FontAwesomeIcons.rightFromBracket,
              label: 'PULANG',
              //ambil jam pulang terakhir jika ada
              value: widget.historyData.any((e) => !e['isMasuk']) 
                  ? widget.historyData.firstWhere((e) => !e['isMasuk'])['jam']
                  : '--:--:--',
              color: widget.historyData.any((e) => e['isMasuk'] == false) 
              ? Colors.redAccent 
              : Colors.grey.shade400,
            ),
          ],
        ),
        const SizedBox(height: 15),
        Text(
          formattedDate,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
          ),
        ),
      ],
    ),
  );
}
  //card waktu presensi
  Widget _buildQuickStatCard({
  required IconData icon,
  required String label,
  required String value,
  required Color color,
}) {
  return Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25), 
        border: Border.all(color: Colors.white30, width: 1),
        color: Colors.white.withOpacity(0.1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: FaIcon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w900),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

  Widget _buildHistoryCard(Map<String, dynamic> data) {
  bool isMasuk = data['isMasuk'];
  return Container(
    margin: const EdgeInsets.only(bottom: 15),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 10,
          offset: const Offset(0, 5),
        ),
      ],
      border: Border.all(color: Colors.grey.shade100),
    ),
    child: Row(
      children: [
        //icon device
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF2731A1).withOpacity(0.05),
            borderRadius: BorderRadius.circular(15),
          ),
          child: FaIcon(
            isMasuk ? FontAwesomeIcons.mobileScreenButton : FontAwesomeIcons.mobileRetro,
            color: const Color(0xFF2731A1),
          ),
        ),
        const SizedBox(width: 12),
        //tanggal dan device
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                child: Text(
                  data['tanggal'],
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isMasuk ? "Smartphone" : "Mesin Kantor",
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              data['jam'],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF2D3436),
              ),
            ),
            const SizedBox(height: 4),
            FaIcon(
              isMasuk ? FontAwesomeIcons.signInAlt : FontAwesomeIcons.signOutAlt,
              size: 18,
              color: isMasuk ? Colors.green : Colors.red,
            ),
          ],
        ),
      ],
    ),
  );
}

}

