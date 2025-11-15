import 'package:flutter/material.dart';
import 'question_model.dart';
import 'result_page.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _questionIndex = 0;
  int _totalScore = 0;
  final List<Question> _questions = quizQuestions;

  void _answerQuestion(bool isCorrect) {
    if (isCorrect) {
      _totalScore++;
    }
    if (_questionIndex < _questions.length - 1) {
      setState(() {
        _questionIndex++;
      });
    } else {
      _showResults();
    }
  }

  void _showResults() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          score: _totalScore,
          totalQuestions: _questions.length,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Question currentQuestion = _questions[_questionIndex];
    final double progress = (_questionIndex + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pertanyaan ${_questionIndex + 1}/${_questions.length}'),
        automaticallyImplyLeading: false,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6.0),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.deepPurple[100],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.amber),
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Center(
                  child: Text(
                    currentQuestion.questionText,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            Text(
              'Pilih Jawaban:',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            Expanded(
              child: ListView(
                children: currentQuestion.answers.map((answer) {
                  return _buildAnswerButton(answer);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswerButton(Answer answer) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      child: InkWell(
        onTap: () => _answerQuestion(answer.isCorrect),
        borderRadius: BorderRadius.circular(12.0),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: Colors.deepPurple.withAlpha(51),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.radio_button_unchecked,
                color: Colors.deepPurple[300],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  answer.text,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}