import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'main_wrapper.dart';

class UbahPasswordPage extends StatefulWidget {
  const UbahPasswordPage({super.key});

  @override
  State<UbahPasswordPage> createState() => _UbahPasswordPageState();
}

class _UbahPasswordPageState extends State<UbahPasswordPage> {
  //controller untuk field yang bisa diedit
  final TextEditingController _passBaruController = TextEditingController();
final TextEditingController _confirmPassController = TextEditingController();
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final TextEditingController suffixController = TextEditingController(text: "26");

  //variabel untuk toggle hide/show password
  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, //user harus klik tombol untuk tutup
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                //icon centang
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 80,
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  "BERHASIL!",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2731A1),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Password berhasil diubah",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 30),
                
                //tombol OK
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context); //tutup dialog
                    Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const MainWrapper()),
                    (route) => false, // Hapus semua riwayat halaman sebelumnya biar gak berat
                  );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2731A1), Color(0xFFE32E2E)],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        "OKE",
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
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(  
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(25, 30, 25, 160),
                  child: Column(
                    children: [
                      _buildPasswordField(
                        label: "NIK", 
                        value: "3578152608900001", 
                        icon: Icons.badge_outlined, 
                        canEdit: false
                      ),
                      _buildPasswordField(
                        label: "Suffix", 
                        value: "26", 
                        icon: Icons.label, 
                        canEdit: true,
                        controller: suffixController,
                      ),
                      const SizedBox(height: 10),
                      //yang bisa diedit
                      _buildPasswordField(
                        label: "PASSWORD LAMA",
                        icon: Icons.lock_outline,
                        canEdit: true,
                        controller: oldPasswordController,
                        isPassword: true,
                        obscureText: _obscureOld,
                        suffixIcon: _obscureOld ? Icons.visibility_off : Icons.visibility,
                        onToggle: () => setState(() => _obscureOld = !_obscureOld),
                      ),
                      _buildPasswordField(
                        label: "PASSWORD BARU",
                        icon: Icons.lock_reset_outlined,
                        canEdit: true,
                        controller: newPasswordController,
                        isPassword: true,
                        obscureText: _obscureNew,
                        suffixIcon: _obscureNew ? Icons.visibility_off : Icons.visibility,
                        onToggle: () => setState(() => _obscureNew = !_obscureNew),
                      ),
                      _buildPasswordField(
                        label: "KONFIRMASI PASSWORD BARU",
                        icon: Icons.check_circle_outline,
                        canEdit: true,
                        controller: confirmPasswordController,
                        isPassword: true,
                        obscureText: _obscureConfirm,
                        suffixIcon: _obscureConfirm ? Icons.visibility_off : Icons.visibility,
                        onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
                      ),
                      const SizedBox(height: 48),
                      _buildBottomSaveButton(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 10, 
        bottom: 25, 
        left: 10, 
        right: 10
      ),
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
            child: Text(
              "Ubah Password",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 48), 
        ],
      ),
    );
  }

  Widget _buildPasswordField({
    required String label,
    String? value,
    required IconData icon,
    required bool canEdit,
    TextEditingController? controller,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggle,
    IconData? suffixIcon, 
    VoidCallback? onSuffixTap,
  }) {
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
            controller: controller, 
            initialValue: controller == null ? value : null, 
            
            enabled: canEdit,
            obscureText: isPassword ? obscureText : false,
            style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
            decoration: InputDecoration(
              icon: Icon(icon, color: Colors.black54, size: 22),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
              hintText: canEdit ? "$label" : null,
              hintStyle: const TextStyle(fontSize: 14, color: Colors.black26),
              suffixIcon: isPassword 
                ? IconButton(
                    icon: Icon(suffixIcon), 
                    onPressed: onToggle,
                  )
                : null,
            ),
          ),
        ),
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

Widget _buildBottomSaveButton() {
  return Container(
    width: double.infinity,
    height: 55,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: const LinearGradient(
        colors: [Color(0xFFE32E2E), Color(0xFF2731A1)],
        begin: Alignment(-1, -1),
        end: Alignment(0.5, 0.9),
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
        String passBaru = newPasswordController.text;
        String confirmPass = confirmPasswordController.text;

        //kalau input kosong (nggak ada yang dirubah)
        if (passBaru.isEmpty || confirmPass.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Silakan isi password baru Anda")),
          );
          return; 
        }

        //mengecek Password Baru dan Konfirmasi sama atau gak
        if (passBaru != confirmPass) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Konfirmasi password tidak cocok!")),
          );
          return; 
        }

        // kalau semua valid, muncul pop up sukses
        _showSuccessDialog(context);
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
}