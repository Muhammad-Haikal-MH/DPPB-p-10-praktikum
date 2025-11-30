// Menghapus kelas ProfilePageRoute dan logika Navigator.pop()

import 'package:flutter/material.dart';
// import '../main.dart'; // Import main.dart untuk akses rute

class ProfilePage extends StatelessWidget {
  final bool isTab; 

  const ProfilePage({super.key, this.isTab = true});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.person, size: 50, color: Colors.black54),
            const SizedBox(height: 16),
            Text(
              isTab ? 'Halaman Profil pake navbar' : 'Halaman Profil pake named route',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
            ),
            const SizedBox(height: 8),
            const Text(
              'Muhammad Haikal',
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 14),
            ),
            const Text(
              '707012400003',
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 14),
            ),
            const Text(
              'SIKC 48-03',
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 14),
            ),
            
          ],
        ),
      ),
    );
  }
}

// Halaman Profil yang diakses melalui Named Route
class ProfilePageRoute extends StatelessWidget {
  const ProfilePageRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Profil'), 
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // isTab=false karena ini adalah route terpisah
            const ProfilePage(isTab: false), 
            const SizedBox(height: 40),
            ElevatedButton.icon(
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali ke Homepage'),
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

// class ProfilePage extends StatelessWidget {
//   final bool isTab;

//   const ProfilePage({super.key, this.isTab = true});

//   @override
//   Widget build(BuildContext context) {
//     Widget textSection = Container(
//       padding: const EdgeInsets.all(48.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: const [
//           Center(
//             child: CircleAvatar(
//               radius: 60,
//               backgroundImage: AssetImage('assets/images/profil.jpg'),
//             ),
//           ),
//           SizedBox(height: 20),
//           Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "@dipiniy",
//                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                 ),
//                 Text(
//                   "devineyyyyyyyy@gmail.com",
//                   style: TextStyle(fontSize: 16),
//                 ),
//                 SizedBox(height: 14),
//                 Text(
//                   "lorem ipsum dolor sit amet, consectetur adipiscing elit.",
//                   textAlign: TextAlign.center,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );

//     return textSection; 
//   }
// }

// // Halaman Profil yang diakses melalui Named Route

// class ProfilePageRoute extends StatelessWidget {
//   const ProfilePageRoute({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Profil'),
//         backgroundColor: const Color.fromARGB(166, 240, 125, 255),
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: <Widget>[
//             const ProfilePage(isTab: false),
//             const SizedBox(height: 40),

//             ElevatedButton.icon(
//               icon: const Icon(Icons.arrow_back),
//               label: const Text('Kembali ke Homepage'),
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
