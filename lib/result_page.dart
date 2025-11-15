import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const ResultPage({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  String get _resultMessage {
    double percentage = score / totalQuestions;
    if (percentage >= 0.9) {
      return 'Luar Biasa! Kamu menguasainya!';
    } else if (percentage >= 0.7) {
      return 'Kerja Bagus! Sedikit lagi sempurna!';
    } else if (percentage >= 0.5) {
      return 'Tidak Buruk! Terus belajar!';
    } else {
      return 'Perlu belajar lagi, jangan menyerah!';
    }
  }

  @override
  Widget build(BuildContext context) {
    final double percentage = score / totalQuestions;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasil Kuis'),
        automaticallyImplyLeading: false,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.deepPurple[50]!,
              const Color(0xFFF0F2F5),
            ],
          ),
        ),
        width: double.infinity,

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 8,
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        _resultMessage,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: 150,
                        height: 150,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: percentage,
                              strokeWidth: 12,
                              backgroundColor: Colors.grey[300],
                              valueColor: AlwaysStoppedAnimation<Color>(
                                percentage > 0.7
                                    ? Colors.green
                                    : (percentage > 0.4
                                    ? Colors.orange
                                    : Colors.red),
                              ),
                            ),
                            Center(
                              child: Text(
                                '${(percentage * 100).toInt()}%',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Skor Kamu: $score / $totalQuestions',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 48),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.refresh),
                        label: const Text('ULANGI KUIS'),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}