import 'package:flutter/material.dart';
import 'api_service.dart';
import 'user_model.dart';

class ProfileScreen extends StatelessWidget {
  final int userId;
  final ApiService _apiService = ApiService();

  ProfileScreen({required this.userId, Key? key}) : super(key: key);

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
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 223, 159, 238),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 165, 100, 175).withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: AppBar(
                toolbarHeight: 70,
                centerTitle: false,
                titleSpacing: 0,
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
                title: const Text(
                  "MY PROFILE",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.0,
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),

      body: FutureBuilder<UserModel>(
        future: _apiService.getUserProfile(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFFD18CE0)));
          }
          
          if (snapshot.hasError) {
            return Center(child: Text("Lỗi: ${snapshot.error}"));
          }

          if (snapshot.hasData) {
            final user = snapshot.data!;
            
            return Column(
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
                            spreadRadius: 2,
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(30),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(5),
                              decoration: const BoxDecoration(
                                color: Color.fromARGB(255, 239, 170, 255),
                                shape: BoxShape.circle,
                              ),
                              child: CircleAvatar(
                                radius: 60,
                                backgroundImage: NetworkImage(user.image),
                              ),
                            ),
                            const SizedBox(height: 25),
                            
                            Text(
                              "${user.firstName} ${user.lastName}",
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 192, 112, 210),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              "@${user.username}",
                              style: const TextStyle(color: Colors.grey, fontSize: 16),
                            ),
                            
                            const SizedBox(height: 40),
                            
                            _buildModernInfoTile(Icons.email_outlined, "Email Address", user.email),
                            _buildModernInfoTile(Icons.person_outline, "Full Name", "${user.firstName} ${user.lastName}"),
                            _buildModernInfoTile(Icons.fingerprint, "User ID", "#${user.id}"),
                            
                            const SizedBox(height: 30),
                            
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.edit_note),
                                label: const Text("EDIT PROFILE", style: TextStyle(fontWeight: FontWeight.bold)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(255, 223, 159, 238),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 15),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
          return const Center(child: Text("Không có dữ liệu"));
        },
      ),
    );
  }

  Widget _buildModernInfoTile(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF5FF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color.fromARGB(255, 192, 112, 210), size: 24),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}