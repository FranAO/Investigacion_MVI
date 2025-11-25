import 'dart:math';
import 'package:flutter/foundation.dart';
import 'movie_intent.dart';
import 'movie_state.dart';

class MovieBloc extends ValueNotifier<MovieState> {
  MovieBloc() : super(MovieState());

  void dispatch(MovieIntent intent) {
    switch (intent) {
      case AddMovieIntent():
        _addHandler(intent);
      case RemoveMovieIntent():
        _removeHandler(intent);
      case DecideWinnerIntent():
        _decideHandler();
      case ResetIntent():
        value = MovieState();
    }
  }

  void _addHandler(AddMovieIntent intent) {
    if (intent.title.trim().isEmpty) return;
    final currentList = List<String>.from(value.movies);
    currentList.add(intent.title);
    value = value.copyWith(
        movies: currentList,
        error: null,
        clearWinner: true
    );
  }

  void _removeHandler(RemoveMovieIntent intent) {
    final currentList = List<String>.from(value.movies);
    if (intent.index >= 0 && intent.index < currentList.length) {
      currentList.removeAt(intent.index);
      value = value.copyWith(
          movies: currentList,
          clearWinner: true
      );
    }
  }

  Future<void> _decideHandler() async {
    if (value.movies.isEmpty) {
      value = value.copyWith(error: "Agrega opciones primero");
      return;
    }

    value = value.copyWith(isThinking: true, error: null, clearWinner: true);

    await Future.delayed(const Duration(seconds: 2));

    final random = Random();
    final winnerIndex = random.nextInt(value.movies.length);
    final winnerName = value.movies[winnerIndex];

    value = value.copyWith(
      isThinking: false,
      winner: winnerName,
    );
  }
}