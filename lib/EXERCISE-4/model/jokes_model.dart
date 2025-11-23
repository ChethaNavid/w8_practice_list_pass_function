class JokesData {
  final String title;
  final String description;
  final bool bestJoke;

  JokesData({
    required this.title,
    required this.description,
    this.bestJoke = false,
  });
}
