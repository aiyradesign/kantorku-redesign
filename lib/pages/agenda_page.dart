import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'foto_rapat_page.dart';
import 'kehadiran_rapat_page.dart';
import 'package:kantorku/models/agenda_models.dart'; 
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AgendaPage extends StatefulWidget {
  const AgendaPage({super.key});

  @override
  State<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends State<AgendaPage> {
  Timer? _timer;
  DateTime selectedDate = DateTime.now();

  // AgendaModel yang di folder models/agenda_models
  List<AgendaModel> allAgendas = [
    AgendaModel(jam: "08:00", judul: "Rapat Koordinasi Mingguan", lokasi: "Ruang Rapat Utama", tanggal: DateTime(2026, 1, 21)),
    AgendaModel(jam: "10:30", judul: "Review Desain UI/UX App", lokasi: "Lab Komputer", tanggal: DateTime(2026, 1, 21)),
    AgendaModel(jam: "14:00", judul: "Kunjungan Lapangan", lokasi: "Kecamatan Wonokromo", tanggal: DateTime(2026, 1, 21)),
    AgendaModel(jam: "09:00", judul: "Rapat Evaluasi Bulanan", lokasi: "Ruang Rapat 2", tanggal: DateTime(2026, 1, 22)),
    AgendaModel(jam: "15:00", judul: "Rapat Evaluasi", lokasi: "Ruang Rapat 2", tanggal: DateTime(2026, 1, 21)),
  ];

  //fungsi utk memfilter agenda berdasarkan tanggal yg dipilih
  List<AgendaModel> get filteredAgendas {
    return allAgendas.where((agenda) => 
      agenda.tanggal.year == selectedDate.year &&
      agenda.tanggal.month == selectedDate.month &&
      agenda.tanggal.day == selectedDate.day
    ).toList();
  }

  List<DateTime> generateDates(DateTime centerDate) {
    return List.generate(5, (index) {
      return centerDate.add(Duration(days: index - 2));
    });
  }

  @override
  void initState() {
    super.initState();
    initializeDateFormatting('id_ID', null);
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  bool isTimePassed(String agendaTime) {
    DateTime now = DateTime.now();
    //cek apakah hari ini sama dengan selectedDate
    bool isToday = selectedDate.year == now.year && selectedDate.month == now.month && selectedDate.day == now.day;
    
    if (!isToday) return now.isAfter(selectedDate); //kalo hari kemarin, pasti lewat. kalo besok, belum.

    List<String> splitTime = agendaTime.split(':');
    int hour = int.parse(splitTime[0]);
    int minute = int.parse(splitTime[1]);
    DateTime agendaDateTime = DateTime(now.year, now.month, now.day, hour, minute);
    return now.isAfter(agendaDateTime);
  }

 @override
Widget build(BuildContext context) {
  var agendas = filteredAgendas;

  return Scaffold(
    backgroundColor: Colors.white,
    //pakai column biar header dan list vertikal susunannya
    body: Column(
      children: [
        _buildHeader(),
        Expanded(
          child: Container(
            child: agendas.isEmpty 
              ? _buildEmptyState() 
              : ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(top: 20, bottom: 100, left: 20, right: 20),
                  itemCount: agendas.length,
                  itemBuilder: (context, index) {
                    return _buildTimelineItem(agendas[index], index == agendas.length - 1);
                  },
                ),
          ),
        ),
      ],
    ),
  );
}

  //tampilan jika tidak ada agenda
Widget _buildEmptyState() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
    child: Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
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
                "Agenda Kosong",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3436),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Tidak ada jadwal rapat atau kegiatan\ndi instansi Anda untuk tanggal ini.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade500,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ],
    ),
  );
}

  Widget _buildHeader() {
    String formattedMonth = DateFormat('MMMM yyyy', 'id_ID').format(selectedDate);
    List<DateTime> dates = generateDates(selectedDate);
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
            begin: Alignment(-1,-1), 
            end: Alignment(0.5,0.9), 
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(formattedMonth, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  const Text("AGENDA KERJA", style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 1.2)),
                ],
              ),
              GestureDetector(
                onTap: _showCalendarPopup,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white30),
                  ),
                  child: FaIcon(FontAwesomeIcons.calendar, color: Colors.white),
                ),
              )
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: dates.map((date) {
              bool isSelected = date.day == selectedDate.day && 
                               date.month == selectedDate.month && 
                               date.year == selectedDate.year;
              
              String dayName = DateFormat('EEE', 'id_ID').format(date).toUpperCase();

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDate = date;
                  });
                },
                child: _buildDateItem(dayName, date.day.toString(), isSelected),
              );
            }).toList(),
          )
        ],
      ),
    );
  }

  Widget _buildDateItem(String day, String date, bool isSelected) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isSelected ? Colors.white : Colors.white24),
      ),
      child: Column(
        children: [
          Text(day, style: TextStyle(color: isSelected ? const Color(0xFF2731A1) : Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
          Text(date, style: TextStyle(color: isSelected ? const Color(0xFF2731A1) : Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(AgendaModel data, bool isLast) {
    bool isActive = isTimePassed(data.jam);
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                width: 14, height: 14,
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF535FF7) : Colors.grey[300],
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    width: 2.5,
                    color: isActive ? const Color(0xFF535FF7) : Colors.grey[200],
                  ),
                ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Opacity(
              opacity: isActive ? 1.0 : 0.6,
              child: _buildAgendaCard(data, isActive),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAgendaCard(AgendaModel data, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: const Color(0xFF535FF7).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Text(data.jam, style: const TextStyle(color: Color(0xFF535FF7), fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          const SizedBox(height: 10),
          Text(data.judul, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 5),
          Row(
            children: [
              FaIcon(FontAwesomeIcons.locationDot, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Text(data.lokasi, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              //tombol daftar hadir
              _buildActionButton(
                FontAwesomeIcons.userPlus,
                "Daftar Hadir",
                //ini warnanya jadi abu-abu kalau belum waktunya
                isActive ? Colors.green : Colors.grey.shade400, 
                onTap: isActive 
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => KehadiranRapatPage(agenda: data),
                          ),
                        );
                      }
                    : null, // kalau null tombol tdk akan merespon klik
              ),
              const SizedBox(width: 8),
              _buildActionButton(
                FontAwesomeIcons.camera,
                "Foto Rapat",
                isActive ? const Color.fromARGB(255, 61, 167, 220) : Colors.grey.shade400,
                onTap: isActive
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const FotoRapatPage()),
                        );
                      }
                    : null, //klik dimatikan
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, Color color, {VoidCallback? onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FaIcon(icon, color: Colors.white, size: 14),
              const SizedBox(width: 4),
              Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 10)),
            ],
          ),
        ),
      ),
    );
  }

  void _showCalendarPopup() {
  showDialog(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setDialogState) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              SizedBox(
                height: 300, width: 300,
                child: CalendarDatePicker(
                  initialDate: selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                  onDateChanged: (DateTime date) {
                    setDialogState(() => selectedDate = date);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  width: double.infinity, height: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    gradient: const LinearGradient(colors: [Color(0xFFE32E2E), Color(0xFF2731A1)]),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      //saat klik, panggil setState agar ui utama update
                      setState(() {
                        // selectedDate sudah terupdate dari setDialogState di atas
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
                    child: const Text("TERAPKAN", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              )
            ],
          ),
        );
      },
    ),
  );
}
}