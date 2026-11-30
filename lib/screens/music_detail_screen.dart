import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/music.dart';

class MusicDetailScreen extends StatelessWidget {
  const MusicDetailScreen({required this.music, super.key});

  final Music music;

  @override
  Widget build(BuildContext context) {
    final thumbnail = music.thumbnail ?? '';
    return Scaffold(
      appBar: AppBar(title: Text(music.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            if (thumbnail.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  thumbnail,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              music.title,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Chip(label: Text(music.category)),
            if (thumbnail.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('URL Thumbnail/Audio: ${music.thumbnail}'),
            ],
            const Divider(height: 24),
            Text(
              music.description.isNotEmpty
                  ? music.description
                  : 'Tidak ada deskripsi.',
            ),
          ],
        ),
      ),
    );
  }
}
