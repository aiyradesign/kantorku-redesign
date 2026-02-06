import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:ui';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'history_page.dart';
import 'notifikasi.dart';

class HomePage extends StatefulWidget {
  final  String jamMasuk;
  final  String jamPulang;
  const HomePage({super.key, this.jamMasuk = '--:--', this.jamPulang = '--:--'});

  @override
  State<HomePage> createState() => _HomePageState();
}  

  class _HomePageState extends State<HomePage> {
    String? fotoUrl;
    bool _bolehMunculPopUp = true; //ini buat pop up location
    bool isHeaderBookmarkActive = false; 
    bool isInfoVisible = true; 
    int _currentIndex = 0;

    //list aplikasi 
    final List<Map<String, String>> allApps = [
    {'label': 'Sayang Warga', 'image': 'assets/sayang_warga.png'},
    {'label': 'Padat Karya', 'image': 'assets/padat_karya.png'},
    {'label': 'E-Delivery', 'image': 'assets/e_delivery.png'},
    // tambah aplikasi lainnya
    ];

    List<Map<String, dynamic>> historyList = [];
    // list untuk menampung hasil filter
    List<Map<String, String>> filteredApps = [];
    // list untuk menyimpan nama-nama item yang ada di bookmark
    List<Map<String, String>> bookmarkedItems = [];

  //fungsi untuk bookmark
  void toggleBookmark(String label, String image) {
    setState(() {
      //cari tahu apakah item sudah ada di list
      int index = bookmarkedItems.indexWhere((item) => item['label'] == label);
      
      if (index != -1) {
        // kalau sudah ada, hapus (un-bookmark)
        bookmarkedItems.removeAt(index);
      } else {
        // kalau belum ada, tambahkan ke list favorit
        bookmarkedItems.add({'label': label, 'image': image});
      }
    });
  }

  // fungsi untuk munculin pop up
void _showBookmarkPopup(BuildContext context) {
  // set ikon di atas jadi merah
  setState(() {
    isHeaderBookmarkActive = true;
  });

  showModalBottomSheet(
    context: context,
    isScrollControlled: true, //trueagar bisa diatur tingginya
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        //paksa lebar selebar layar
        width: MediaQuery.of(context).size.width,
        //padding bawah ekstra agar tidak mentok navigasi HP
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 30),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, //tinggi mengikuti isi
          children: [
            //Handle Bar (Indikator tarik)
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const FaIcon(FontAwesomeIcons.bookmark, color: Colors.red, size: 20),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Favorit', 
                        style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2731A1), fontSize: 16)),
                      Text('Akses Cepat', 
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const FaIcon(FontAwesomeIcons.close, color: Colors.red),
                )
              ],
            ),
            
            const SizedBox(height: 30),

            // area konten dikasih SizedBox agar punya ukuran minimal
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 150), // BIAR GAK KEKECILAN
              child: bookmarkedItems.isEmpty
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FaIcon(FontAwesomeIcons.bookmark, size: 60, color: Colors.grey[300]),
                        const SizedBox(height: 10),
                        const Text('Kosong',
                            style: TextStyle(color: Colors.grey, fontSize: 16)),
                      ],
                    )
                  : Wrap(
                      spacing: 60,
                      runSpacing: 60,
                      children: bookmarkedItems.map((item) {
                        return Column(
                          children: [
                            Image.asset(item['image']!, width: 60, height: 60),
                            const SizedBox(height: 8),
                            Text(item['label']!, style: const TextStyle(fontSize: 11)),
                          ],
                        );
                      }).toList(),
                    ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      );
    },
  ).then((_) {
    setState(() {
      isHeaderBookmarkActive = false;
    });
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: _homePage(),
    );
  }

  Widget _homePage() {
  return Column(
    children: [
      _buildHeader(),
      //area bawah header (bisa discroll)
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 140), 
          physics: const BouncingScrollPhysics(), 
          child: Column(
            children: [
              _buildPresensiCard(),
              _buildInfoAlert(),
              // Section: Kemiskinan
              const SizedBox(height: 12),
              _buildMenuSection(
                title: 'KEMISKINAN',
                subtitle: 'LAYANAN UTAMA',
                count: '2',
                sectionIcon: FontAwesomeIcons.userGroup,
                items: [
                  {'image': 'assets/sayang_warga.png', 'label': 'Sayang Warga'},
                  {'image': 'assets/padat_karya.png', 'label': 'Padat Karya'},
                ],
              ),
              const SizedBox(height: 12),
              // Section: GRMS
              _buildMenuSection(
                title: 'GRMS',
                subtitle: 'LAYANAN UTAMA',
                count: '1',
                sectionIcon: FontAwesomeIcons.chartBar,
                items: [
                  {'image': 'assets/e_delivery.png', 'label': 'E-Delivery'},
                ],
              ),
              const SizedBox(height: 12),
              // Section: Manajemen Kinerja
              _buildMenuSection(
                title: 'MANAJEMEN KINERJA',
                subtitle: 'LAYANAN UTAMA',
                count: '4',
                sectionIcon: FontAwesomeIcons.listCheck,
                items: [
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Performance'},
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Kinerja'},
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Monitoring'},
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Reporting'},
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Performanc'},
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Kinerja'},
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Monitoring'},
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Reporting'},
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Performances'},
                  {'image': 'assets/sayang_warga.png', 'label': 'E-Kinerja'},
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    ],
  );
}

  Widget _calendarPage() => const Center(child: Text('Calendar Page'));
  Widget _historyPage() => const Center(child: Text('History Page'));
  Widget _profilePage() => const Center(child: Text('Profile Page'));

  // header
  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 10, // Menghindari status bar
        bottom: 25, 
        left: 20, 
        right: 20
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(-1, -1),
          end: Alignment(0.5, 0.9),
          colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              //search
              Expanded(
                child: GestureDetector(
                  onTap: () => _showSearchPage(context),
                  child: Container(
                    height: 45,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: const [
                        FaIcon(FontAwesomeIcons.magnifyingGlass, color: Colors.grey, size: 16),
                        SizedBox(width: 10),
                        Text(
                          'Cari nama aplikasi...',
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              //ikon bookmark
              GestureDetector(
                onTap: () => _showBookmarkPopup(context),
                child: FaIcon(
                  bookmarkedItems.isNotEmpty ? FontAwesomeIcons.solidBookmark : FontAwesomeIcons.bookmark,
                  color: Colors.white, 
                  size: 20
                ),
              ),
              const SizedBox(width: 8),
              //icon notifikasi
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NotificationPage()),
                  );
                },
                icon: const FaIcon(
                  FontAwesomeIcons.bell, 
                  color: Colors.white, 
                  size: 20
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20), 

          Row(
            children: [
              //foto profil
              Container(
                width: 65, 
                height: 65,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.white.withOpacity(0), width: 2),
                  image: (fotoUrl != null && fotoUrl!.isNotEmpty)
                      ? DecorationImage(
                          image: NetworkImage(fotoUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: (fotoUrl != null && fotoUrl!.isNotEmpty)
                    ? null
                    : const Center(
                        child: FaIcon(
                          FontAwesomeIcons.solidCircleUser,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
              ),
              const SizedBox(width: 15),
              //nama & nama dinas
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Selamat Datang,',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      'Kardiansyah',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'DINAS KOMUNIKASI DAN INFORMATIKA',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // card presensi hari ini 
  Widget _buildPresensiCard() {
    //mengambil waktu sekarang
    DateTime now = DateTime.now();
  
  //membuat format: Hari, Tanggal Bulan Tahun (Bahasa Indonesia)
  String formattedDate = DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(now);
  return Container(
    margin: const EdgeInsets.all(20),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
    decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(24),
        
      ),

    child: Column(
      children: [
        Text(
          formattedDate,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _buildAbsenButton(
              FontAwesomeIcons.signInAlt,
              'MASUK',
              widget.jamMasuk.length >= 5 ? widget.jamMasuk.substring(0, 5) : '--:--',
              Colors.green,
            ),
            const SizedBox(width: 24),
            _buildAbsenButton(
              FontAwesomeIcons.signOutAlt,
              'PULANG',
              widget.jamPulang.length >= 5 ? widget.jamPulang.substring(0, 5) : '--:--',
              Colors.red,
            ),
          ],
        )
      ],
    ),
  );
}

Widget _buildAbsenButton(IconData icon, String label, String time, Color iconColor) {
  bool isTimeEmpty = time.contains('--');
  return Expanded(
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0),
              borderRadius: BorderRadius.circular(10),
            ),
            child: FaIcon(icon, color: isTimeEmpty ? Colors.grey.withOpacity(0.7) : iconColor, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  time, 
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildButtonHeader(
  IconData icon,
  Color iconColor,
  {VoidCallback? onTap}
  ) {
    return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white.withOpacity(0.5)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: FaIcon(icon, color: Colors.white, size: 20),
    ),
    );
}


  Widget _buildInfoAlert() {
    //logic : jika isInfoVisible false, maka return widget kosong (SizedBox)
    if (!isInfoVisible) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.red[50],
        border: Border.all(color: Colors.red.shade200),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 40, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'INFORMASI',
                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 12),
                ),
                SizedBox(height: 4),
                Text(
                  'Anda belum absen hari ini, silakan absen dahulu!',
                  style: TextStyle(color: Colors.red, fontSize: 12)
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              constraints: const BoxConstraints(),
              padding: const EdgeInsets.all(10),
              icon: const FaIcon(FontAwesomeIcons.xmarkCircle, color: Colors.red, size: 20),
              onPressed: () {
                //logic: ubah state jd false
                setState(() {
                  isInfoVisible = false;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  //menu utama section
Widget _buildMenuSection({
  required String title,
  required String subtitle,
  required String count,
  required IconData sectionIcon,
  required List<Map<String, String>> items,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(sectionIcon, color: Colors.red, size: 22),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 10)),
              ],
            ),
            const Spacer(),
            CircleAvatar(
              radius: 10,
              backgroundColor: Colors.grey[200],
              child: Text(count, style: const TextStyle(fontSize: 10, color: Colors.black)),
            ),
          ],
        ),
        const SizedBox(height: 15),

        // MENGGUNAKAN WRAP: biar pas item banyak, otomatis turun ke bawah
        Wrap(
          spacing: 10, //jarak horizontal antar aplikasi
          runSpacing: 20, //jarak vertikal antar baris
          alignment: WrapAlignment.start,
          children: items.map((item) {
            //pakai SizedBox untuk memaksa lebar jadi 4 kolom
            return SizedBox(
              // Rumus: (Lebar Layar - Padding Samping - (Jarak antar item * 3)) / 4
              width: (MediaQuery.of(context).size.width - 40 - 30) / 4,
              child: _buildMenuItem(item['image']!, item['label']!),
            );
          }).toList(),
        ),
      ],
    ),
  );
}

Widget _buildMenuItem(String assetPath, String label) {
  bool isBookmarked = bookmarkedItems.any((item) => item['label'] == label);

  return Column( 
    mainAxisSize: MainAxisSize.min,
    children: [
      Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 60,
            height: 60,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Image.asset(assetPath, fit: BoxFit.contain),
          ),
          
          Positioned(
            top: -5,
            right: -5,
            child: GestureDetector(
              onTap: () => toggleBookmark(label, assetPath),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                ),
                child: FaIcon(
                  isBookmarked ? FontAwesomeIcons.solidBookmark : FontAwesomeIcons.bookmark, 
                  color: Colors.red, 
                  size: 10,
                ),
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      Text(
        label,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
        textAlign: TextAlign.center,
        maxLines: 2, 
        overflow: TextOverflow.ellipsis,
      ),
    ],
  );
}


void _showSearchPage(BuildContext context) {
  //reset hasil filter setiap search dibuka
  filteredApps = []; 

  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: "Search",
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (context, anim1, anim2) {
      return StatefulBuilder( //search bar bisa update secara real-time
        builder: (context, setState) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Column(
              children: [
                //header search
                Container(
                  padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 10, bottom: 20, left: 20, right: 20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
                        begin: Alignment(-1,-1), 
                        end: Alignment(0.5,0.9), 
                    ),
                  ),
                  child: Row(
                    children: [
                      //search bar
                      Expanded(
                        child: Container(
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: TextField(
                            autofocus: true,
                            decoration: const InputDecoration(
                              hintText: 'Cari nama aplikasi...',
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 10, top: 10),
                                child: FaIcon(FontAwesomeIcons.search, color: Colors.grey, ),
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(vertical: 10),
                            ),
                            onChanged: (value) {
                              setState(() {
                                if (value.isEmpty) {
                                  filteredApps = [];
                                } else {
                                  //search logic: filter berdasarkan huruf yang diketik
                                  filteredApps = allApps
                                      .where((app) => app['label']!
                                          .toLowerCase()
                                          .contains(value.toLowerCase()))
                                      .toList();
                                }
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      //tombol batal
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text(
                          'Batal',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),

                //area hasil pencarian
                Expanded(
                  child: filteredApps.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FaIcon(FontAwesomeIcons.search, size: 80, color: Colors.grey.withOpacity(0.1)),
                              const SizedBox(height: 10),
                              const Text(
                                'MULAI KETIK NAMA APLIKASI...',
                                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                              ),
                            ],
                          ),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.all(20),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 20,
                            crossAxisSpacing: 20,
                          ),
                          itemCount: filteredApps.length,
                          itemBuilder: (context, index) {
                            final app = filteredApps[index];
                            //mengecek apakah item ini sudah ada di favorit
                            bool isBookmarked = bookmarkedItems.any((item) => item['label'] == app['label']);

                            return Column(
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    //icon aplikasi
                                    Image.asset(app['image']!, width: 60, height: 60),
                                    Positioned(
                                      top: -5,
                                      right: -5,
                                      child: GestureDetector(
                                        onTap: () {
                                          //pakai StatefulBuilder's setState untuk update UI Search
                                          setState(() {
                                            toggleBookmark(app['label']!, app['image']!);
                                          });
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                                          ),
                                          child: FaIcon(
                                            isBookmarked ? FontAwesomeIcons.solidBookmark : FontAwesomeIcons.bookmark,
                                            color: Colors.red,
                                            size: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  app['label']!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                                ),
                              ],
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
}