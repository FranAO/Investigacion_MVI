sealed class MovieIntent {}

class AddMovieIntent extends MovieIntent {
  final String title;
  AddMovieIntent(this.title);
}

class RemoveMovieIntent extends MovieIntent {
  final int index;
  RemoveMovieIntent(this.index);
}

class DecideWinnerIntent extends MovieIntent {}

class ResetIntent extends MovieIntent {}