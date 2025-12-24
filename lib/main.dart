import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/* =========================
   MODEL
========================= */
class Post {
  final int id;
  final String title;
  final String body;

  Post({
    required this.id,
    required this.title,
    required this.body,
  });
}

/* =========================
   DUMMY DATA (NON-GIBBERISH)
========================= */
final List<Post> posts = [
  Post(
    id: 1,
    title: 'Understanding RESTful API',
    body:
        'A RESTful API is an architectural style used for communication between '
        'client and server applications. It relies on standard HTTP methods such as '
        'GET, POST, PUT, and DELETE to manage resources efficiently.',
  ),
  Post(
    id: 2,
    title: 'Why Flutter is Popular',
    body:
        'Flutter allows developers to build cross-platform applications using a single '
        'codebase. It provides high performance, fast development cycles, and a rich set '
        'of customizable widgets.',
  ),
  Post(
    id: 3,
    title: 'Mobile App Development Basics',
    body:
        'Mobile app development involves designing, building, and maintaining applications '
        'for mobile devices. Key aspects include UI design, performance optimization, and '
        'secure data handling.',
  ),
  Post(
    id: 4,
    title: 'Networking in Flutter',
    body:
        'Flutter supports HTTP networking through packages such as http and dio. These '
        'libraries make it easy to fetch data from APIs and handle JSON responses.',
  ),
];

/* =========================
   APP
========================= */
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Post App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const PostListPage(),
    );
  }
}

/* =========================
   POST LIST PAGE
========================= */
class PostListPage extends StatelessWidget {
  const PostListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(post.title),
              subtitle: const Text('Tap to read more...'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PostDetailPage(post: post),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/* =========================
   POST DETAIL PAGE
========================= */
class PostDetailPage extends StatelessWidget {
  final Post post;

  const PostDetailPage({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Detail'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              post.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              post.body,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
