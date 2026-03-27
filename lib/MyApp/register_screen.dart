import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class RegisterScreen extends StatelessWidget {
  final TextEditingController userController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  void handleRegister(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xFFD18CE0)),
      ),
    );

    try {
      var response = await Dio().post('https://dummyjson.com/users/add', data: {
        'username': userController.text,
        'email': emailController.text,
        'password': passController.text,
      });

      if (context.mounted) Navigator.pop(context);

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Đăng ký thành công: ${response.data['username']}"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );

        await Future.delayed(const Duration(seconds: 2));
        
        if (context.mounted) {
          Navigator.pop(context);
        }
      }
    } catch (e) {
      if (context.mounted) Navigator.pop(context); 
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Lỗi: $e"), 
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5FF), 
      
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(105),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 25, left: 23, right: 23, bottom: 10),
            child: Container(
              alignment: const Alignment(-0.2, 0.3), 
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 223, 159, 238),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 165, 100, 175).withOpacity(0.3),
                    spreadRadius: 1, blurRadius: 10, offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: false,
                titleSpacing: 0,
                leading: Padding(
                  padding: const EdgeInsets.only(top: 12), 
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                title: const Padding(
                  padding: EdgeInsets.only(top: 15),
                  child: Text(
                    "CREATE ACCOUNT",
                    style: TextStyle(
                      fontWeight: FontWeight.w900, 
                      letterSpacing: 1.5, 
                      fontSize: 18, 
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(25, 0, 25, 25),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(255, 206, 135, 224).withOpacity(0.15),
                      spreadRadius: 2, blurRadius: 20, offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(color: Color(0xFFFDF5FF), shape: BoxShape.circle),
                        child: const Icon(Icons.person_add_alt_1_rounded, size: 70, color: Color(0xFFD18CE0)),
                      ),
                      const SizedBox(height: 10),
                      const Text("Join us and start shopping!", style: TextStyle(color: Colors.grey, fontSize: 14)),
                      
                      const SizedBox(height: 35),
                      _buildTextField(
                        controller: userController,
                        label: "Username",
                        icon: Icons.person_outline,
                      ),
                      const SizedBox(height: 15),

                      _buildTextField(
                        controller: emailController,
                        label: "Email",
                        icon: Icons.email_outlined,
                      ),
                      const SizedBox(height: 15),

                      _buildTextField(
                        controller: passController,
                        label: "Password",
                        icon: Icons.lock_outline,
                        isPassword: true,
                      ),
                      
                      const SizedBox(height: 35),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () => handleRegister(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 223, 159, 238),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            elevation: 5,
                            shadowColor: const Color.fromARGB(255, 223, 159, 238).withOpacity(0.5),
                          ),
                          child: const Text("SIGN UP", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                        ),
                      ),
                      
                      const SizedBox(height: 15),
                      
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Đã có tài khoản? Đăng nhập ngay",
                          style: TextStyle(color: Color(0xFFD18CE0), fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        prefixIcon: Icon(icon, color: const Color(0xFFD18CE0), size: 22),
        filled: true,
        fillColor: const Color(0xFFFDF5FF),
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xFFD18CE0), width: 1.5),
        ),
      ),
    );
  }
}