class MovieState {
  final List<String> movies;
  final bool isThinking;
  final String? winner;
  final String? error;

  MovieState({
    this.movies = const [],
    this.isThinking = false,
    this.winner,
    this.error,
  });

  MovieState copyWith({
    List<String>? movies,
    bool? isThinking,
    String? winner,
    String? error,
    bool clearWinner = false,
  }) {
    return MovieState(
      movies: movies ?? this.movies,
      isThinking: isThinking ?? this.isThinking,
      winner: clearWinner ? null : (winner ?? this.winner),
      error: error,
    );
  }
}