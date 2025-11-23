import 'package:flutter/material.dart';
import 'data/jokes.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(
  MaterialApp(
    home: FavoriteJokes(),
  ),
);

class FavoriteJokes extends StatefulWidget {
  const FavoriteJokes({
    super.key,
  });

  @override
  State<FavoriteJokes> createState() => _FavoriteJokesState();
}

class _FavoriteJokesState extends State<FavoriteJokes> {
  int? favoriteJoke;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: jokes.length,
              itemBuilder: (context, index) {
                final joke = jokes[index];
                final isFavorite = favoriteJoke == index;
                return JokeCard(
                  title: joke.title,
                  description: joke.description,
                  isFavorite: isFavorite,
                  onFavoriteClick: () {
                    setState(() {
                      favoriteJoke = index;
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class JokeCard extends StatelessWidget {
  final String title;
  final String description;
  final bool isFavorite;
  final VoidCallback onFavoriteClick;
  const JokeCard({
    super.key,
    required this.title,
    required this.description,
    required this.isFavorite,
    required this.onFavoriteClick,
  });

  IconData get icon => isFavorite ? Icons.favorite : Icons.favorite_outline;

  Color get iconColor => isFavorite ? Colors.red : Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  title: Text(title, style: TextStyle(color: Colors.green)),
                  subtitle: Text(description),
                  trailing: IconButton(
                    onPressed: onFavoriteClick,
                    icon: Icon(icon, color: iconColor),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
