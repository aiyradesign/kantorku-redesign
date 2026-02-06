import 'package:flutter/material.dart';
import 'package:kantorku/pages/lupa_password.dart';
import 'package:kantorku/pages/main_wrapper.dart';
import 'home_page.dart';
import 'register_page.dart';
import 'kebijakan_privasi.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscurePassword = true;
  bool _rememberMe = false;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nikController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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
                                      textAlign: TextAlign.center,
                                      'Selamat datang di Aplikasi KantorKu, silakan login untuk menggunakan akses',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2731A1),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 30),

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
                                      prefixIcon: Icon(
                                        Icons.person,
                                        color: Color(0xFF2731A1),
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
                                      prefixIcon: const Icon(
                                        Icons.vpn_key,
                                        color: Color(0xFF2731A1),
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

                                  const SizedBox(height: 10),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                    //ingat saya?
                                    Row(
                                      children: [
                                        SizedBox(
                                          height: 24,
                                          width: 24,
                                          child: Checkbox(
                                            value: _rememberMe,
                                            activeColor: const Color(0xFF2731A1), 
                                            onChanged: (value) {
                                              setState(() {
                                                _rememberMe = value!;
                                              });
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        const Text(
                                          'Ingat Saya?',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    
                                    //lupa password
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(builder: (context) => const LupaPasswordPage()),
                                          );
                                      },
                                      child: const Text(
                                        'Lupa Password?',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                  const SizedBox(height: 24),

                                  //tombol login
                                  GestureDetector(
                                    onTap: () {
                                      if (_formKey.currentState!
                                          .validate()) {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                MainWrapper(),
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
                                          'LOGIN',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  Row(
                                    children: const [
                                      // Expanded(
                                      //     child:
                                      //         Divider(thickness: 2)),
                                      // Padding(
                                      //   padding: EdgeInsets.symmetric(
                                      //       horizontal: 8),
                                      //   // child: Text(
                                      //   //   'ATAU',
                                      //   //   style: TextStyle(
                                      //   //       fontWeight:
                                      //   //           FontWeight.bold),
                                      //   // ),
                                      // ),
                                      // // Expanded(
                                      // //     child:
                                      // //         Divider(thickness: 1)),
                                    ],
                                  ),

                                  // const SizedBox(height: 16),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                                    children: [
                                      const Text(
                                        'Belum memiliki akun?',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF000000),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(builder: (context) => const RegisterPage()),
                                          );
                                        },
                                        child: const Text(
                                          'Registrasi sekarang',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF2731A1), 
                                            fontWeight: FontWeight.bold,
                                            // decoration: TextDecoration.underline, 
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 24),

                                  //kebijakan privasi
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const KebijakanPrivasi(),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color:
                                            const Color(0xff009ef7),
                                        borderRadius:
                                            BorderRadius.circular(10),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          'Kebijakan & Privasi',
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

                              const SizedBox(height: 16),

                              SizedBox(
                                height: 40,
                                child: Center(
                                  child: Image.asset('assets/logo_surabaya.png'),
                                )
                              ),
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
}
