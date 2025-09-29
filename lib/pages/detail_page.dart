import 'package:flutter/material.dart';
import 'package:pert2/models/game_store.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatelessWidget {
  final GameStore game;

  const DetailPage({super.key, required this.game});

  Future<void> _launchLink(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Tidak bisa membuka link: $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(game.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // gambar utama
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(game.imageUrls[0]),
            ),
            const SizedBox(height: 16),

            // nama game
            Text(
              game.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // review + rilis
            Text("⭐ Review: ${game.reviewAverage} (${game.reviewCount} ulasan)"),
            Text("📅 Rilis: ${game.releaseDate}"),

            const SizedBox(height: 16),

            // deskripsi
            Text(
              game.about,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 16),

            // tags
            Wrap(
              spacing: 6,
              children: game.tags
                  .map((tag) => Chip(
                        label: Text(tag),
                        backgroundColor: Colors.blue.shade100,
                      ))
                  .toList(),
            ),

            const SizedBox(height: 16),

            // screenshot tambahan
            if (game.imageUrls.length > 1) ...[
              const Text("Screenshots:",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              SizedBox(
                height: 150,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: game.imageUrls.length,
                  itemBuilder: (context, i) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(game.imageUrls[i]),
                      ),
                    );
                  },
                ),
              ),
            ],

            const SizedBox(height: 24),

            // tombol buka link
            if (game.linkStore.isNotEmpty)
              Center(
                child: ElevatedButton.icon(
                  onPressed: () => _launchLink(game.linkStore),
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text("Buka di Store"),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
