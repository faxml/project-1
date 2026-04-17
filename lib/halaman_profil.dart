import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  bool isEditing = false;


  String fotoAsset = "assets/profile.jpg";
  String nama = "Hasma Wasilatul Al Fariz";
  

  String email = "hasmawasilatulalfariz@gmail.com";
  String jenisKelamin = "Laki-Laki";
  String telepon = "+62 852-9370-1124";
  String alamat = "Batang, Gringsing, Krengseng, Jawa Tengah, Indonesia";
  String tanggalLahir = "20 Desember 2005";
  String pekerjaan = "Mahasiswa";

 
  late TextEditingController namaController;
  late TextEditingController emailController;
  late TextEditingController jenisKelaminController;
  late TextEditingController teleponController;
  late TextEditingController alamatController;
  late TextEditingController tanggalLahirController;
  late TextEditingController pekerjaanController;

  @override
  void initState() {
    super.initState();

    namaController = TextEditingController(text: nama);
    emailController = TextEditingController(text: email);
    jenisKelaminController = TextEditingController(text: jenisKelamin);
    teleponController = TextEditingController(text: telepon);
    alamatController = TextEditingController(text: alamat);
    tanggalLahirController = TextEditingController(text: tanggalLahir);
    pekerjaanController = TextEditingController(text: pekerjaan);
  }

  @override
  void dispose() {
    namaController.dispose();
    emailController.dispose();
    jenisKelaminController.dispose();
    teleponController.dispose();
    alamatController.dispose();
    tanggalLahirController.dispose();
    pekerjaanController.dispose();
    super.dispose();
  }

  void _simpanData() {
    setState(() {
      nama = namaController.text;
      email = emailController.text;
      jenisKelamin = jenisKelaminController.text;
      telepon = teleponController.text;
      alamat = alamatController.text;
      tanggalLahir = tanggalLahirController.text;
      pekerjaan = pekerjaanController.text;
      isEditing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Profil Saya',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: isEditing ? "Simpan" : "Edit Profil",
            icon: Icon(isEditing ? Icons.check_circle : Icons.edit),
            onPressed: () {
              if (isEditing) {
                _simpanData();
              } else {
                setState(() => isEditing = true);
              }
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            

            Container(
              height: 150,
              decoration: const BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                     
                        Container(
                          width: 130,
                          height: 130,
                          decoration: BoxDecoration(
                            border: Border.all(
                                width: 4,
                                color: Theme.of(context).scaffoldBackgroundColor),
                            boxShadow: [
                              BoxShadow(
                                spreadRadius: 2,
                                blurRadius: 10,
                                color: Colors.black.withValues(alpha: 0.15),
                                offset: const Offset(0, 5),
                              )
                            ],
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                              image: AssetImage(fotoAsset),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 75),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Center(
                child: isEditing
                    ? TextField(
                        controller: namaController,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        decoration: const InputDecoration(
                          hintText: "Nama Anda",
                          isDense: true,
                        ),
                      )
                    : Text(
                        nama,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 20),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileItem(
                      context, Icons.email, "Email", email, emailController),
                  const SizedBox(height: 15),
                  _buildProfileItem(
                      context, Icons.person, "Jenis Kelamin", jenisKelamin, jenisKelaminController),
                  const SizedBox(height: 15),
                  _buildProfileItem(
                      context, Icons.phone, "Nomor Telepon", telepon, teleponController),
                  const SizedBox(height: 15),
                  _buildProfileItem(
                      context, Icons.location_on, "Alamat", alamat, alamatController),
                  const SizedBox(height: 15),
                  _buildProfileItem(
                      context, Icons.calendar_today, "Tanggal Lahir", tanggalLahir, tanggalLahirController),
                  const SizedBox(height: 15),
                  _buildProfileItem(
                      context, Icons.work, "Pekerjaan", pekerjaan, pekerjaanController),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(BuildContext context, IconData icon, String title, 
      String value, TextEditingController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 3),
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.blue),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        subtitle: isEditing
            ? TextField(
                controller: controller,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 5),
                  border: InputBorder.none,
                  hintText: "Masukkan $title",
                ),
              )
            : Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
      ),
    );
  }
}
