import 'package:flutter/material.dart';
import 'package:pert2/data/game_store_data.dart';
import 'package:pert2/pages/detail_page.dart';
import 'package:pert2/pages/login_page.dart';
import 'package:pert2/pages/profile_page.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Homepage"),
        actions: [
          // ke halaman profile
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
            icon: const Icon(Icons.person),
          ),
          // logout ke halaman login
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout_outlined, color: Colors.red),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Halo $username",
                style:
                    const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: gameList.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // jumlah kolom
                  mainAxisSpacing: 16, // jarak vertikal antar item
                  crossAxisSpacing: 16, // jarak horizontal antar item
                  childAspectRatio: 0.8, // biar kotak lebih proporsional
                ),
                itemBuilder: (context, index) {
                  return _gameStore(context, index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // widget untuk item game
  Widget _gameStore(BuildContext context, int index) {
    final game = gameList[index];
    return InkWell(
      onTap: () {
        // navigasi ke halaman detail
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(game: game),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.cyanAccent,
          border: Border.all(width: 2, color: Colors.black54),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  game.imageUrls[0],
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              game.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            Text("Review: ${game.reviewAverage}"),
          ],
        ),
      ),
    );
  }
}
