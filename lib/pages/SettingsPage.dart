// import 'package:flutter/material.dart';

// // c. Halaman Pengaturan (SettingsPage)
// class SettingsPage extends StatelessWidget {
//   final bool isTab; // Tetap ada, tetapi bisa diabaikan karena tidak ada rute lain

//   const SettingsPage({super.key, this.isTab = true}); // Default selalu true

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Icon(Icons.settings, size: 50, color: Colors.black54),
//             const SizedBox(height: 16),
//             const Text(
//               'Halaman Pengaturan',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
//             ),
//             const SizedBox(height: 8),
//             const Text(
//               'Opsi dan preferensi aplikasi tersedia di sini.',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 14),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// Menghapus kelas SettingsPageRoute dan logika Navigator.pop()

import 'package:flutter/material.dart';
// import '../main.dart'; // Import main.dart untuk akses rute

class SettingsPage extends StatelessWidget {
  final bool isTab;

  const SettingsPage({super.key, this.isTab = true}); 

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.settings, size: 50, color: Colors.black54),
            const SizedBox(height: 16),
            Text(
              isTab ? 'Halaman Pengaturan pake navbar' : 'Halaman Pengaturan named route',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
            ),
            const SizedBox(height: 8),
            const Text(
              'settings bingung isinya apaan ya.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Pengaturan yang diakses melalui Named Route
class SettingsPageRoute extends StatelessWidget {
  const SettingsPageRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Pengaturan'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // isTab=false karena ini adalah route terpisah
            const SettingsPage(isTab: false), 
            const SizedBox(height: 40),
            ElevatedButton.icon(
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali ke Halaman Utama'),
              onPressed: () {
                // Gunakan Navigator.pop() untuk kembali ke rute sebelumnya
                Navigator.pop(context); // Requirement: Navigator.pop()
              },
            ),
          ],
        ),
      ),
    );
  }
}


// codingannya dipiniy
// import 'package:flutter/material.dart';

// class SettingsPage extends StatelessWidget {
//   final bool isTab;

//   const SettingsPage({super.key, this.isTab = true});

//   Widget buildSettingItem(String title, IconData icon) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             Icon(icon, size: 26),
//             const SizedBox(width: 16),
//             Text(title, style: const TextStyle(fontSize: 18)),
//           ],
//         ),
//         const SizedBox(height: 16),
//         const Divider(thickness: 1),
//         const SizedBox(height: 16),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(32.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           buildSettingItem("Notifications", Icons.notifications),
//           buildSettingItem("Privacy & Security", Icons.lock),
//           buildSettingItem("Help & Support", Icons.help),
//           buildSettingItem("About", Icons.info),
//         ],
//       ),
//     );
//   }
// }

// // Halaman Pengaturan yang diakses melalui Named Route
// class SettingsPageRoute extends StatelessWidget {
//   const SettingsPageRoute({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Setting'),
//         backgroundColor: const Color.fromARGB(166, 240, 125, 255),
//       ),

//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: <Widget>[
//           const SettingsPage(isTab: false),
//           const SizedBox(height: 40),
//           Padding(
//             padding: const EdgeInsets.all(32.0),
//             child: ElevatedButton.icon(
//               icon: const Icon(Icons.arrow_back),
//               label: const Text('Kembali ke Halaman Utama'),
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }