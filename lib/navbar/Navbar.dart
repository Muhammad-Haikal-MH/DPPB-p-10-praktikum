  import 'package:flutter/material.dart';
  import 'package:praktik10/pages/HomePage.dart';
  import 'package:praktik10/pages/ProfilePage.dart';
  import 'package:praktik10/pages/SettingsPage.dart';

  // Widget utama yang mengimplementasikan Tab Bar
  // codingan untuk bottom navigasi nya
  class TabBasePage extends StatelessWidget {
    const TabBasePage({super.key});

    @override
    Widget build(BuildContext context) {
      return DefaultTabController(
        length: 3, // Jumlah tab: Home, Profile, Settings
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Aplikasi apa aja dah'),
            centerTitle: true,
            elevation: 1, // Tampilan sederhana
          ),
          // TabBarView akan menampilkan konten halaman yang sesuai
          body: const TabBarView(
            children: [
              HomePage(),
              // isTab=true untuk menunjukkan ini adalah tampilan dalam Tab
              ProfilePage(isTab: true), 
              SettingsPage(isTab: true),
            ],
          ),
          // Tab Bar ditempatkan di bagian bawah (Requirement: Nav Bar di bawah)
          bottomNavigationBar: const TabBar(
            indicatorColor: Colors.blue, 
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Utama'),
              Tab(icon: Icon(Icons.person), text: 'Profil'),
              Tab(icon: Icon(Icons.settings), text: 'Pengaturan'),
            ],
          ),
        ),
      );
    }
  }


// codingan agar navigasinya diatas

// class TabBasePage extends StatelessWidget {
//     const TabBasePage({super.key});

//     @override
//     Widget build(BuildContext context) {
//       return DefaultTabController(
//         length: 3, // Jumlah tab: Home, Profile, Settings
//         child: Scaffold(
//           appBar: AppBar(
//             bottom: const TabBar(
//             indicatorColor: Colors.blue, 
//             labelColor: Colors.blue,
//             unselectedLabelColor: Colors.grey,
//             tabs: [
//               Tab(icon: Icon(Icons.home), text: 'Utama'),
//               Tab(icon: Icon(Icons.person), text: 'Profil'),
//               Tab(icon: Icon(Icons.settings), text: 'Pengaturan'),
//             ],
//           ),
//         ),
//           // TabBarView akan menampilkan konten halaman yang sesuai
//           body: const TabBarView(
//             children: [
//               HomePage(),
//               // isTab=true untuk menunjukkan ini adalah tampilan dalam Tab
//               ProfilePage(isTab: true), 
//               SettingsPage(isTab: true),
//             ],
//           ),
//           // Tab Bar ditempatkan di bagian bawah (Requirement: Nav Bar di bawah)
          
//         ),
//       );
//     }
//   }

// import 'package:flutter/material.dart';

// class btmNavbar extends StatelessWidget {
//   final int indexNavbar;

//   const btmNavbar({super.key, required this.indexNavbar});

//   void _onTapNav(BuildContext context, int index){
//     switch (index) {
//       case 0:
//         // Navigator.pushReplacementNamed(context, '/');
//         Navigator.pushNamed(context, '/', arguments:index );
//         break;
//       case 1:
//         // Navigator.pushReplacementNamed(context, '/profile');
//         Navigator.pushNamed(context, '/profile',arguments: index);
//         break;
//       case 2:
//         // Navigator.pushReplacementNamed(context, '/settings');
//         Navigator.pushNamed(context, '/settings', arguments: index);
//         break;
//       default:
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BottomNavigationBar(
//       currentIndex: indexNavbar,
//       onTap: (index) => _onTapNav(context, index),
//       items: const [
//         BottomNavigationBarItem(
//         icon: Icon(Icons.home),
//         label: 'Home',
//         ),
//         BottomNavigationBarItem(
//         icon: Icon(Icons.person),
//         label: 'Profile',
//         ),
//         BottomNavigationBarItem(
//         icon: Icon(Icons.settings),
//         label: 'Settings',
//         ),
//       ],
//     );
//   }
// }