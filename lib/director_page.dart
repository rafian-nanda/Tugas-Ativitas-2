import 'package:flutter/material.dart';
import 'models/movie.dart';
import 'pages/movie_detail_page.dart';
import 'data/nolan_movies.dart';

void main() => runApp(const CineframeApp());

class CineframeApp extends StatelessWidget {
  const CineframeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Cineframe',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF5F5F5)),
        home: const DirectorPage(),
      );
}

class DirectorPage extends StatelessWidget {
  const DirectorPage({super.key});

  static const _director = _Director(
    name: 'Christopher Nolan',
    photoUrl: 'https://image.tmdb.org/t/p/w200/xuAIuYSmsUzKlUMBFGVZaWsY3DZ.jpg',
  );

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        body: SafeArea(
          child: LayoutBuilder(builder: (context, constraints) {
            final w = constraints.maxWidth;
            final mobile = w < 600;
            final desktop = w >= 900;
            final pad = mobile ? 16.0 : 32.0;
            final cols = desktop ? 4 : (mobile ? 2 : 3);
            final ratio = desktop ? 0.7 : 0.62;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: pad, vertical: 12),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.canPop(context) ? Navigator.pop(context) : null,
                        child: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A)),
                      ),
                      const SizedBox(width: 12),
                      const Text('CINEFRAME',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: Color(0xFF1A1A1A))),
                    ],
                  ),
                ),
                Divider(height: 1, color: Colors.grey.shade300),
                const SizedBox(height: 16),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: pad),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Container(
                          width: 50,
                          height: 50,
                          color: const Color(0xFF333333),
                          child: Image.network(_director.photoUrl, fit: BoxFit.cover,
                              loadingBuilder: (_, c, p) => p == null ? c : const Center(child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white70))),
                              errorBuilder: (_, e, s) => const Center(child: Icon(Icons.person, color: Colors.white70, size: 28))),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(_director.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xFF1A1A1A))),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: pad),
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols, crossAxisSpacing: 16, mainAxisSpacing: 20, childAspectRatio: ratio),
                      itemCount: nolanMovies.length,
                      itemBuilder: (_, i) => MovieCard(
                        movie: nolanMovies[i],
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MovieDetailPage(movie: nolanMovies[i]))),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      );
}

class _Director {
  final String name;
  final String photoUrl;
  const _Director({required this.name, required this.photoUrl});
}

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  const MovieCard({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF333333),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 6, offset: const Offset(0, 3))],
                  ),
                  child: Image.network(movie.posterUrl, fit: BoxFit.cover,
                      loadingBuilder: (_, c, p) => p == null
                          ? c
                          : Container(color: const Color(0xFF333333), child: const Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white70)))),
                      errorBuilder: (_, e, s) => Container(
                          color: const Color(0xFF555555),
                          padding: const EdgeInsets.all(8),
                          child: Center(child: Text(movie.title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14))))),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.grey.shade300, width: 1)),
              child: Center(child: Text(movie.genre, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF1A1A1A)))),
            ),
          ],
        ),
      );
}
