import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class KebijakanPrivasi extends StatelessWidget {
  const KebijakanPrivasi({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Tidak bisa membuka $url');
    }
  }

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.grey[50],
    body: SingleChildScrollView(   
      child: Column(
        children: [
          _buildHeader(context),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20), 
            child: Column(
              children: [
                Center(
                  child: Text(
                    'Pembaruan 22 November 2023',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildPrivacyItem(
                  title: 'PENGANTAR',
                  content: 'Pemberitahuan privasi berikut ini menjelaskan bagaimana kami Pemerintah Kota Surabaya mengumpulkan, menyimpan, menggunakan, mengolah, menguasai, mengungkapkan, dan melindungi informasi Pribadi anda. Pemberitahuan Privasi ini berlaku untuk Pengguna aplikasi seluler, situs web kami.\n\nDengan menyetujui Pemberitahuan Privasi, anda mengakui bahwa anda telah membaca dan memahami Pemberitahuan Privasi ini dan menyetujui segala ketentuannya. Secara khusus, anda setuju dan memberikan persetujuan kepada kami untuk mengumpulkan, menggunakan, menyimpan, atau mengolah Informasi Pribadi anda sesuai dengan Pemberitahuan Privasi ini.',
                  isInitiallyExpanded: true,
                ),
                _buildPrivacyItem(
                  title: 'INFORMASI YANG DIKUMPULKAN',
                  content: Column(
                    children: [
                      _buildBulletItem('Bagaimana kami mengumpulkan informasi pribadi anda?\nInformasi Pribadi yang kami kumpulkan didapatkan melalui Penanggung Jawab Lapangan untuk setiap OPD (Organisasi perangkat Daerah). Kami juga mengumpulkan informasi perangkat dan teknis dari anda, dan informasi lain yang mungkin anda kirimkan saat anda menggunakan Aplikasi kami. Jika anda memilih untuk tidak menyediakan informasi tersebut, kami tidak akan dapat menyediakan Aplikasi kepada anda secara normal. Aplikasi ini mengumpulkan data lokasi untuk mengaktifkan fitur pengecekan lokasi Saudara dengan titik pusat yang ditentukan, apakah di dalam radius yang dibolehkan atau di luar radius yang diperbolehkan, bahkan saat aplikasi ditutup atau tidak digunakan.'),
                      _buildBulletItem('Informasi pribadi apa saja yang dikumpulkan?\nInformasi Pribadi berarti informasi yang mengidentifikasi atau dapat digunakan untuk mengidentifikasi, menghubungi, atau menemukan orang atau perangkat yang terkait dengan informasi tersebut. Jenis Informasi Pribadi yang kami kumpulkan bergantung pada keadaan pengumpulan dan sifat layanan yang diminta atau transaksi yang dilakukan. Sepanjang diizinkan oleh Peraturan Perundang-undangan yang Berlaku, kami dapat mengumpulkan, menggunakan, dan menyimpan Informasi Pribadi tentang anda.'),
                      _buildBulletItem('Dimana dan Berapa lama kami menyimpan informasi anda?\nServer kami berlokasi di lingkungan Pemerintah Kota Surabaya sehingga kemanan penyimpanan informasi anda sepenuhnya menjadi tanggung jawab kami. Kami menyimpan informasi anda selama diperlukan untuk memenuhi tujuan pengumpulannya, atau sebagaimana diwajibkan oleh Peraturan Perundang-undangan yang Berlaku. Kami akan berhenti menyimpan Informasi Pribadi, atau menghapus maksud dari dikaitkannya Informasi Pribadi tersebut dengan anda sebagai individu, segera setelah dianggap bahwa tujuan pengumpulan Informasi Pribadi tersebut tidak lagi dibutuhkan dengan menyimpan Informasi Pribadi dan penyimpanan tidak lagi diperlukan.'),
                      _buildBulletItem('Bagaimana kami menggunakan dan mengolah informasi?\nKami mengolah dan melakukan analisis terhadap informasi anda untuk tetap dapat memberikan pelayanan yang terbaik. Dan juga kami menggunakan informasi anda untuk mengatur dan mengelola Akun anda dengan kami, berkomunikasi dengan anda, dan sebaliknya memberi anda berbagai layanan dan fungsi yang tersedia di Aplikasi kami. Kami juga menggunakan informasi anda untuk melakukan pemeliharaan atas Aplikasi kami.'),
                      _buildBulletItem('Bagaimana kami melindungi informasi?\nKerahasiaan Informasi Pribadi anda adalah hal yang terpenting bagi kami. Kami akan memberlakukan upaya terbaik untuk melindungi dan mengamankan Informasi Pribadi anda dari akses, pengumpulan, penggunaan atau pengungkapan oleh orang-orang yang tidak berwenang dan dari pengolahan yang bertentangan dengan hukum, kehilangan yang tidak disengaja, pemusnahan dan kerusakan atau risiko serupa. Namun, pengiriman informasi melalui internet tidak sepenuhnya aman. Walau kami akan berusaha sebaik mungkin untuk melindungi Informasi Pribadi anda, anda mengakui bahwa kami tidak dapat menjamin keutuhan dan keakuratan Informasi Pribadi apa pun yang anda kirimkan melalui Internet, atau menjamin bahwa Informasi Pribadi tersebut tidak akan dicegat, diakses, diungkapkan, diubah atau dihancurkan oleh pihak ketiga yang tidak berwenang, karena faktor-faktor di luar kendali kami. Anda bertanggung jawab untuk menjaga kerahasiaan detail Akun anda dan anda wajib untuk tidak membagikan detail Akun anda, termasuk kata sandi anda dengan siapapun, dan anda harus selalu menjaga dan bertanggung jawab atas keamanan perangkat yang anda gunakan.'),
                    ],
                  ),
                ),
                _buildPrivacyItem(
                  title: 'HAK HUKUM SEBAGAI PENGGUNA', 
                  content: 'Anda mungkin memiliki hak tertentu berdasarkan Peraturan Perundang-undangan yang Berlaku untuk meminta kepada kami terhadap akses kepada, koreksi dari dan/atau penghapusan terhadap Informasi Pribadi anda yang berada dalam penguasaan dan kendali kami. Sepanjang hak ini tersedia bagi anda sesuai dengan ketentuan Peraturan Perundang-undangan yang Berlaku, anda dapat melaksanakan hak tersebut dengan menghubungi kami di perincian yang disediakan di bawah ini.\n\nKami berhak menolak permintaan anda terhadap akses pada, koreksi dari dan/atau penghapusan terhadap, sebagian atau semua Informasi Pribadi anda yang kami kuasai atau kendalikan jika diizinkan atau diperlukan berdasarkan Peraturan Perundang-undangan yang Berlaku. Hal ini termasuk dalam keadaan di mana Informasi Pribadi tersebut dapat berisi referensi kepada orang lain atau di mana permintaan untuk akses atau permintaan untuk mengoreksi atau menghapus adalah untuk alasan yang kami anggap tidak relevan, tidak serius, atau menyulitkan. Tunduk pada Peraturan Perundang-undangan yang Berlaku, kami mencadangkan hak untuk membebankan biaya administratif untuk setiap permintaan akses dan/atau koreksi.',
                ),
                _buildPrivacyItem(
                  title: 'HAPUS AKUN KANTORKU',
                  content: RichText(
                    textAlign: TextAlign.justify,
                    text: TextSpan(
                      style: const TextStyle(fontSize: 13, color: Colors.black, height: 1.6),
                      children: [
                        const TextSpan(text: 'Kami telah menyediakan fitur untuk request hapus akun secara mandiri di '),
                        WidgetSpan(
                          child: GestureDetector(
                            onTap: () => _launchURL('https://kantorku.surabaya.go.id/remove-account'),
                            child: const Text(
                              'kantorku.surabaya.go.id/remove-account',
                              style: TextStyle(
                                color: Color(0xFF2731A1),
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                        const TextSpan(text: ' dan juga kami sudah menonaktifkan pengguna yang sudah tidak lagi bekerja dan atau pensiun di instansi pemerintah kota surabaya secara berkala.'),
                      ],
                    ),
                  ),
                ),
                _buildPrivacyItem(
                  title: 'CARA MENGHUBUNGI KAMI',
                  content: 'Jika anda memiliki pertanyaan atau keluhan sehubungan dengan Pemberitahuan Privasi ini atau jika anda hendak mengakses dan/atau mengoreksi Informasi Pribadi anda, harap hubungi : \n\nBadan Kepegawaian Dan Pengembangan Sumber Daya Manusia\nTelp : (031) 5312144 Fax : (031) 547440\nEmail : bkpsdm@surabaya.go.id\nAlamat : Jl. Jimerto 25-27 Lt.3, Surabaya\n\nDinas Komunikasi dan Informatika\nTlp : (031) 5312144 Psw. 384 / 241\nEmail : dinkominfo@surabaya.go.id\nAlamat : Jl. Jimerto 25-27 Lt.5, Surabaya',
                ),
              ],
            ),
          ),
          const SizedBox(height: 50), 
        ],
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
              "Kebijakan Privasi",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 48), 
        ],
      ),
    );
  }

  Widget _buildPrivacyItem({
    required String title,
    required dynamic content,
    bool isInitiallyExpanded = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        initiallyExpanded: isInitiallyExpanded,
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF2731A1),
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        //Menghilangkan border bawaan ExpansionTile saat dibuka
        shape: const Border(),
        collapsedShape: const Border(),
        //konten saat list dibuka
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: content is String ? Text(
              content,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black87,
                height: 1.6, 
              ),
              textAlign: TextAlign.justify,
            )
            : content,
          ),
        ],
      ),
    );
  }

    Widget _buildBulletItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0), //jarak antar poin
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, //simbol tetap di atas kalau teks panjang
        children: [
          const Text(
            "  •  ", 
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                height: 1.5, //jarak antar baris
                color: Colors.black87,
              ),
              textAlign: TextAlign.justify, //rata kanan kiri sesuai gambar
            ),
          ),
        ],
      ),
    );
  }
}