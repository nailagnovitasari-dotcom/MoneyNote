import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget buildItem(
    String image,
    String title,
    String subtitle,
  ) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),

        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            image,
            width: 60,
            height: 60,
            fit: BoxFit.contain,
          ),
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),

        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: const Color(0xff1565C0),
        foregroundColor: Colors.white,
        title: const Text(
          "Profil",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage(
                "assets/images/naila.png",
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Ghita Naila",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Mahasiswa Sistem Informasi",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 30),

            buildItem(
              "assets/images/unpam.png",
              "Universitas",
              "Universitas Pamulang",
            ),

            buildItem(
              "assets/images/si.png",
              "Program Studi",
              "Sistem Informasi Serang",
            ),

            buildItem(
              "assets/images/ktm.jpeg",
              "KTM",
              "Mahasiswa Universitas Pamulang",
            ),

            buildItem(
              "assets/images/moneynote.png",
              "Aplikasi",
              "MoneyNote v1.0",
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Padding(
                padding: EdgeInsets.all(18),
                child: Column(
                  children: [

                    Text(
                      "Tentang Aplikasi",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(
                      "MoneyNote merupakan aplikasi pencatatan keuangan mahasiswa yang dibuat menggunakan Flutter dan SQLite. Aplikasi ini membantu pengguna mencatat pemasukan, pengeluaran, melihat statistik keuangan, serta mengelola transaksi secara offline dengan tampilan yang sederhana dan mudah digunakan.",
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                    ),

                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "© 2026 MoneyNote",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}