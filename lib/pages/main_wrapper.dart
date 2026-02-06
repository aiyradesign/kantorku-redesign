import 'dart:ui';
import 'package:flutter/material.dart';
import 'home_page.dart'; 
import 'agenda_page.dart'; 
import 'profile_page.dart';
import 'history_page.dart';
import 'package:intl/intl.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

bool _globalSudahMunculAlert = false;
class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;
  late List<Widget> _pages;
  late PageController _pageController;
  String jamMasukGlobal = '--:--:--';
  String jamPulangGlobal = '--:--:--';
  List<Map<String, dynamic>> globalHistoryList = [];

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
    _updatePages();

    _pageController = PageController(initialPage: _currentIndex);
    if (!_globalSudahMunculAlert) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showLocationPermission(context);
        _globalSudahMunculAlert = true; 
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // pake stack biar navigasi bisa melayang di atas konten
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(), 
            children: _pages,
          ),
          
          // navigasi di paling bawah layar
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildBottomNav(),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, bottom: 30), 
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: SizedBox(
          height: 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _navItem(Icons.home, 0),
              _navItem(Icons.calendar_month, 1),
              _buildFab(),
              _navItem(Icons.history, 2),
              _navItem(Icons.person_outline, 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, int index) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
          _pageController.jumpToPage(index);
        });
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isActive ? Colors.red.withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: isActive ? Colors.red : Colors.grey,
          size: 24,
        ),
      ),
    );
  }

void _prosesAbsensi() {
  DateTime now = DateTime.now();
  String jam = DateFormat('HH:mm:ss').format(now);
  String tanggal = DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(now);

  setState(() {
    //untuk mengecek apakah hari ini sudah ada absen masuk atau belum
    bool sudahMasuk = globalHistoryList.any((item) => 
      item['tanggal'] == tanggal && item['isMasuk'] == true);

    if (!sudahMasuk) {
      jamMasukGlobal = jam;
      globalHistoryList.insert(0, {
        'tanggal': tanggal,
        'jam': jam,
        'isMasuk': true,
      });
    } else {
      jamPulangGlobal = jam;
      globalHistoryList.insert(0, {
        'tanggal': tanggal,
        'jam': jam,
        'isMasuk': false,
      });
    }
    _updatePages();
  });
  
  //feedback sukses
  _showSucces(context); 
}
  //tombol fingerprint
 Widget _buildFab() {
  return SizedBox(
    height: 60,
    width: 60,
    child: GestureDetector(
      onLongPress: _prosesAbsensi, 
      onTap: () => _showFingerprintAlert(context), 
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: const Center(
          child: Icon(Icons.fingerprint, color: Colors.white, size: 40),
        ),
      ),
    ),
  );
}

  //fungsi tekan lama alert 
  void _showFingerprintAlert(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.error_outline, color: Colors.red, size: 50),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Tekan tombol lama untuk mencatat presensi Anda.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 30),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2731A1), Color(0xFFE32E2E)],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'MENGERTI',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  //fungsi sukses absen
  void _showSucces(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.greenAccent.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: FaIcon(FontAwesomeIcons.circleCheck, color: Colors.greenAccent, size: 50),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Presensi Anda berhasil dicatat',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 30),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2731A1), Color(0xFFE32E2E)],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'OK',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  //ini kalo udah finger maka di halaman home jam masuknya muncul
  void _updatePages(){
    _pages = [
      HomePage(jamMasuk: jamMasukGlobal, jamPulang: jamPulangGlobal), 
      const AgendaPage(), 
      HistoryPage(historyData: globalHistoryList),
      const ProfilePage(),
    ];
  }

  //pas habis login muuncul pop up location permission
  void _showLocationPermission(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.1), 
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5), 
        child: Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent, 
          insetPadding: const EdgeInsets.symmetric(horizontal: 40),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white, 
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, 
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: FaIcon(
                    FontAwesomeIcons.location,
                    color: Color(0xFFE32E2E),
                    size: 40,
                  ),
                ),
                const SizedBox(height: 24),
                
                const Text(
                  'LOCATION PERMISSION',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2731A1),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Lokasi dibutuhkan untuk mengetahui presensi Anda secara akurat dan menghitung jarak Anda dari poin lokasi kantor Anda.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 32),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
                          begin: Alignment(-1,-1), 
                          end: Alignment(0.5,0.9), 
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'MENGERTI',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
}