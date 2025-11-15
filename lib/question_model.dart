class Question {
  final String questionText;
  final List<Answer> answers;

  Question({required this.questionText, required this.answers});
}

class Answer {
  final String text;
  final bool isCorrect;

  Answer({required this.text, required this.isCorrect});
}

final List<Question> quizQuestions = [
  Question(
    questionText: 'Apa ibukota dari negara Jepang?',
    answers: [
      Answer(text: 'Beijing', isCorrect: false),
      Answer(text: 'Seoul', isCorrect: false),
      Answer(text: 'Tokyo', isCorrect: true),
      Answer(text: 'Bangkok', isCorrect: false),
    ],
  ),
  Question(
    questionText: 'Planet apa yang dikenal sebagai "Planet Merah"?',
    answers: [
      Answer(text: 'Mars', isCorrect: true),
      Answer(text: 'Jupiter', isCorrect: false),
      Answer(text: 'Venus', isCorrect: false),
      Answer(text: 'Saturnus', isCorrect: false),
    ],
  ),
  Question(
    questionText: 'Siapa yang melukis "Mona Lisa"?',
    answers: [
      Answer(text: 'Michelangelo', isCorrect: false),
      Answer(text: 'Vincent van Gogh', isCorrect: false),
      Answer(text: 'Pablo Picasso', isCorrect: false),
      Answer(text: 'Leonardo da Vinci', isCorrect: true),
    ],
  ),
  Question(
    questionText: 'Apa nama samudra terbesar di dunia?',
    answers: [
      Answer(text: 'Atlantik', isCorrect: false),
      Answer(text: 'Pasifik', isCorrect: true),
      Answer(text: 'Hindia', isCorrect: false),
      Answer(text: 'Arktik', isCorrect: false),
    ],
  ),
  Question(
    questionText: 'Di negara manakah Tembok Besar berada?',
    answers: [
      Answer(text: 'India', isCorrect: false),
      Answer(text: 'Mesir', isCorrect: false),
      Answer(text: 'Tiongkok (China)', isCorrect: true),
      Answer(text: 'Peru', isCorrect: false),
    ],
  ),
];