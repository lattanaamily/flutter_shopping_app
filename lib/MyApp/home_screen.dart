import 'package:flutter/material.dart';
import 'package:my_first_app/MyApp/profile_screen.dart';
import 'package:my_first_app/MyApp/shopping_screen.dart';
import 'package:my_first_app/MyApp/user_model.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final UserModel userData;

  HomeScreen({required this.userData, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                
                title: const Text(
                  "HOME",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.0,
                    fontSize: 22,
                    color: Colors.white,
                  ),
                ),
                centerTitle: false,
                titleSpacing: 7,
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: Builder(
                  builder: (context) => IconButton(
                    padding: const EdgeInsets.only(left: 10),
                    icon: const Icon(Icons.menu, color: Colors.white),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: IconButton(
                      icon: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 18,
                        child: CircleAvatar(
                          backgroundImage: NetworkImage(userData.image),
                          radius: 16,
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProfileScreen(userId: userData.id),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      
      drawer: Drawer(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFD18CE0)),
              accountName: Text(
                "${userData.firstName} ${userData.lastName}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              accountEmail: Text(userData.email),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  backgroundImage: NetworkImage(userData.image),
                  radius: 35,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.apps, color: Color(0xFFD18CE0)),
              title: const Text("App (Shopping)", style: TextStyle(fontWeight: FontWeight.w600)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ShoppingScreen()),
                );
              },
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(left: 16, top: 10, bottom: 5),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "THÔNG TIN TÁC GIẢ",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline, color: Colors.blue),
              title: Text("Họ và tên: Theppanya Lattana"),
              subtitle: const Text("Mã sinh viên : 22T1020809"),
            ),
            ListTile(
              leading: const Icon(Icons.school_outlined, color: Colors.orange),
              title: const Text("Lớp: Công nghệ thông tin"),
              subtitle: const Text("Đề tài: Flutter Login & Shopping App"),
            ),
            const Spacer(),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),

      body: Container(
        width: double.infinity,
        color: const Color(0xFFFDF5FF), 
        child: Column(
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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.auto_awesome, 
                        color: Color.fromARGB(255, 206, 186, 211), 
                        size: 60
                      ),
                      const SizedBox(height: 30),
                      Text(
                        "Welcome, ${userData.firstName}!",
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w900,
                          color: Color.fromARGB(255, 192, 112, 210),
                          letterSpacing: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        "Have a nice shopping day!",
                        style: TextStyle(
                          color: Colors.grey, 
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ShoppingScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 223, 159, 238),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                        ),
                        child: const Text("START SHOPPING", style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}