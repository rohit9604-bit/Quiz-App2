class QuizQuestion {
  const QuizQuestion(this.text, this.answers);

  final String text;
  final List<String> answers;

  List<String> getShuffledAnswers() {
    var shuffledList = List.of(answers); //copying the list of answers
    shuffledList.shuffle(); //shuffle the values of copied list
    return shuffledList; //returning shuffled list
  }
}
