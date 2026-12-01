import 'package:lab6_quizzler/Question.dart';
class QuizBrain {
  int _questionNumber = 0;

  final List<Question> _questionBank = [
   Question('Flutter sử dụng ngôn ngữ Dart để viết ứng dụng.', true),
  Question('Flutter chỉ có thể tạo ứng dụng cho Android.', false),
  Question('Gọi setState() yêu cầu Flutter dựng lại giao diện của widget có trạng thái.', true),
  ];

  String getQuestionText() {
    return _questionBank[_questionNumber].questionText;
  }

  bool getCorrectAnswer() {
    return _questionBank[_questionNumber].questionAnswer;
  }

  void nextQuestion() {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
    }
  }

  bool isFinished() {
    return _questionNumber >= _questionBank.length - 1;
  }

  void reset() {
    _questionNumber = 0;
  }
}

final QuizBrain quizBrain = QuizBrain();