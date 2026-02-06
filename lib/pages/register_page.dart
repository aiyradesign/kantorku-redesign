import 'package:flutter/material.dart';
import 'home_page.dart';
import 'login_page.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? selectedStatus;
  String? selectedInstansi;
  String? selectedUnitKerja;
  String? selectedJabatan;

//data dummy
  List<String> listStatus = ['PNS', 'PPPK', 'Tenaga Kontrak'];
  List<String> listInstansi = ['DINAS KOMUNIKASI', 'WALIKOTA', 'BPB LINMAS'];
  List<String> listUnitKerja = ['wsjus', 'adhnein' 'shbaibojd'];
  List<String> listJabatan = ['fcee', 'dce', 'wueawu'];
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController nikController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController teleponController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(-1,-1), 
            end: Alignment(-0.2,-0.2), 
            colors: [
              Color(0xFFE32E2E),
              Color(0xFF2731A1), 
            ],
          ),
        ),

        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  Image.asset(
                    'assets/logo_kantorku.png',
                    height: 100,
                    width: 100,
                    fit: BoxFit.contain,
                    ),
                  const SizedBox(height: 30),
                ],
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      padding: EdgeInsets.only(
                        bottom:
                            MediaQuery.of(context).padding.bottom + 20,
                      ),
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints(minHeight: constraints.maxHeight),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            mainAxisAlignment:
                                MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Text(
                                      'Register',
                                      style: TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2731A1),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 30),

                                  //form status pegawai
                                  _buildDropdownField(
                                    label: 'Status Pegawai',
                                    hint: '--- Pilih Status ---',
                                    value: selectedStatus,
                                    items: listStatus,
                                    onChanged: (val) => setState(() => selectedStatus = val),
                                  ),
                                  const SizedBox(height: 24),
                                  //form nik
                                  const Text(
                                    'NIK',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  TextFormField(
                                    controller: nikController,
                                    validator: (value) {
                                      if (value == null ||
                                          value.isEmpty) {
                                        return 'NIK tidak boleh kosong';
                                      }
                                      return null;
                                    },
                                    decoration: const InputDecoration(
                                      hintText: 'Masukkan NIK Anda',
                                      hintStyle:
                                        TextStyle(fontSize: 12),
                                      prefixIcon: Padding(
                                        padding: const EdgeInsets.only(left: 10, top: 10),
                                        child: FaIcon(
                                        FontAwesomeIcons.idCard,
                                        color: Color(0xFF2731A1),
                                        ),
                                    ),
                                  )
                                  ),

                                  const SizedBox(height: 24),

                                  //form nama
                                  const Text(
                                    'Nama',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  TextFormField(
                                    controller: namaController,
                                    validator: (value) {
                                      if (value == null ||
                                          value.isEmpty) {
                                        return 'Nama tidak boleh kosong';
                                      }
                                      return null;
                                    },
                                    decoration: const InputDecoration(
                                      hintText: 'Masukkan nama Anda',
                                      hintStyle:
                                        TextStyle(fontSize: 12),
                                      prefixIcon: Icon(
                                        Icons.person,
                                        color: Color(0xFF2731A1),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  //form email
                                  const Text(
                                    'Email Address',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  TextFormField(
                                    controller: emailController,
                                    validator: (value) {
                                      if (value == null ||
                                          value.isEmpty) {
                                        return 'Email tidak boleh kosong';
                                      }
                                      return null;
                                    },
                                    decoration: const InputDecoration(
                                      hintText: 'Masukkan Email Anda',
                                      hintStyle:
                                        TextStyle(fontSize: 12),
                                       prefixIcon: Padding(
                                        padding: const EdgeInsets.only(left: 10, top: 10),
                                        child: FaIcon(
                                        FontAwesomeIcons.envelope,
                                        color: Color(0xFF2731A1),
                                        ),
                                    ),
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  //instansi
                                  _buildDropdownField(
                                    label: 'Instansi',
                                    hint: '--- Pilih Instansi ---',
                                    value: selectedInstansi,
                                    items: listInstansi,
                                    onChanged: (val) => setState(() => selectedInstansi = val),
                                  ),

                                  const SizedBox(height: 24),

                                  //unit kerja
                                  _buildDropdownField(
                                    label: 'Unit Kerja',
                                    hint: 'Pilih Unit Kerja',
                                    value: selectedUnitKerja,
                                    items: listUnitKerja,
                                    onChanged: (val) => setState(() => selectedUnitKerja = val),
                                  ),

                                  const SizedBox(height: 24),

                                  //form jabatan
                                  _buildDropdownField(
                                    label: 'Jabatan',
                                    hint: 'Pilih Jabatan',
                                    value: selectedJabatan,
                                    items: listJabatan,
                                    onChanged: (val) => setState(() => selectedJabatan = val),
                                  ),

                                  const SizedBox(height: 24),

                                  //form No Telepon/WA
                                  const Text(
                                    'No. Telepon/WA',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  TextFormField(
                                    controller: teleponController,
                                    validator: (value) {
                                      if (value == null ||
                                          value.isEmpty) {
                                        return 'No. Telepeon/WA tidak boleh kosong';
                                      }
                                      return null;
                                    },
                                    decoration: const InputDecoration(
                                      hintText: 'Masukkan No. Telepon/WA Anda',
                                      hintStyle:
                                      TextStyle(fontSize: 12),
                                      prefixIcon: Padding(
                                        padding: const EdgeInsets.only(left: 10, top: 10),
                                        child: FaIcon(
                                        FontAwesomeIcons.mobile,
                                        color: Color(0xFF2731A1),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  const Text(
                                    'Password',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  TextFormField(
                                    controller: passwordController,
                                    obscureText: _obscurePassword,
                                    validator: (value) {
                                      if (value == null ||
                                          value.isEmpty) {
                                        return 'Password tidak boleh kosong';
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      hintText:
                                          'Masukkan Password Anda',
                                      hintStyle:
                                          const TextStyle(fontSize: 12),
                                      prefixIcon: Padding(
                                        padding: const EdgeInsets.only(left: 10, top: 10),
                                        child: FaIcon(
                                        FontAwesomeIcons.key,
                                        color: Color(0xFF2731A1),
                                        ),
                                      ),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          _obscurePassword
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            _obscurePassword =
                                                !_obscurePassword;
                                          });
                                        },
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  //form konfirmasi password
                                  const Text(
                                    'Konfirmasi Password',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  TextFormField(
                                    controller: confirmPasswordController,
                                    obscureText: _obscureConfirm,
                                    validator: (value) {
                                      if (value == null ||
                                          value.isEmpty) {
                                        return 'Password tidak boleh kosong';
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      hintText:
                                          'Masukkan password Anda sekali lagi',
                                      hintStyle:
                                          const TextStyle(fontSize: 12),
                                      prefixIcon: Padding(
                                        padding: const EdgeInsets.only(left: 10, top: 10),
                                        child: FaIcon(
                                        FontAwesomeIcons.lock,
                                        color: Color(0xFF2731A1),
                                        ),
                                      ),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          _obscureConfirm ? Icons.visibility_off: Icons.visibility,
                                        ),
                                        onPressed: (){
                                          setState((){
                                            setState(() {
                                              _obscureConfirm = !_obscureConfirm;
                                            });
                                          });
                                        }
                                      ),
                                    ),
                                  ),
                            
                                  const SizedBox(height: 32),

                                  GestureDetector(
                                    onTap: () {
                                      if (_formKey.currentState!
                                          .validate()) {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                HomePage(),
                                          ),
                                        );
                                      }
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                              begin: Alignment(-1,0),
                                              end: Alignment(1,-0.7),
                                              colors: [
                                                Color(0xFFE32E2E),
                                                Color(0xFF2731A1),
                                              ],
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(10),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          'REGISTRASI',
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

                              const SizedBox(height: 32),

                              SizedBox(
                                height: 40,
                                child: Center(
                                  child: Image.asset('assets/logo_surabaya.png'),
                                )
                              ),
                              const SizedBox(height: 24),
                            ],
                            
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true, //biar lebarnya penuh
          hint: Text(hint, style: const TextStyle(fontSize: 12)),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item, style: const TextStyle(fontSize: 14)),
            );
          }).toList(),
          onChanged: onChanged,
          validator: (value) => value == null ? '$label tidak boleh kosong' : null,
        ),
      ],
    );
  }
}
