
import 'package:flutter/material.dart';
import 'app_theme.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int score = 0;
  int? selectedAnswer;
  bool finished = false;

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'كم عدد أركان الإسلام؟',
      'answers': ['ثلاثة', 'أربعة', 'خمسة', 'ستة'],
      'correct': 2,
    },
    {
      'question': 'ما أول سورة في القرآن الكريم؟',
      'answers': ['البقرة', 'الفاتحة', 'الإخلاص', 'الناس'],
      'correct': 1,
    },
    {
      'question': 'في أي شهر يصوم المسلمون؟',
      'answers': ['محرم', 'شعبان', 'رمضان', 'شوال'],
      'correct': 2,
    },
    {
      'question': 'كم عدد الصلوات المفروضة يوميًا؟',
      'answers': ['ثلاث', 'أربع', 'خمس', 'ست'],
      'correct': 2,
    },
    {
      'question': 'ما قبلة المسلمين؟',
      'answers': ['المسجد النبوي', 'الكعبة المشرفة', 'المسجد الأقصى', 'جبل عرفات'],
      'correct': 1,
    },
    {
      'question': 'من خاتم الأنبياء والمرسلين؟',
      'answers': ['موسى عليه السلام', 'عيسى عليه السلام', 'محمد ﷺ', 'إبراهيم عليه السلام'],
      'correct': 2,
    },
    {
      'question': 'ما أطول سورة في القرآن الكريم؟',
      'answers': ['آل عمران', 'البقرة', 'النساء', 'المائدة'],
      'correct': 1,
    },
    {
      'question': 'كم عدد أركان الإيمان؟',
      'answers': ['أربعة', 'خمسة', 'ستة', 'سبعة'],
      'correct': 2,
    },
  ];

  void answerQuestion(int index) {
    if (selectedAnswer != null) return;

    setState(() {
      selectedAnswer = index;

      if (index == questions[currentQuestion]['correct']) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
        selectedAnswer = null;
      } else {
        finished = true;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      selectedAnswer = null;
      finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الاختبارات الإسلامية')),
      body: finished ? _buildResult() : _buildQuestion(),
    );
  }

  Widget _buildQuestion() {
    final question = questions[currentQuestion];
    final answers = question['answers'] as List<String>;
    final correct = question['correct'] as int;

    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 15),
          Text(
            'السؤال ${currentQuestion + 1} من ${questions.length}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppTheme.gold,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: (currentQuestion + 1) / questions.length,
            backgroundColor: AppTheme.cardColor,
            color: AppTheme.gold,
          ),
          const SizedBox(height: 35),
          Text(
            question['question'],
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppTheme.ivory,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          ...List.generate(answers.length, (index) {
            final isSelected = selectedAnswer == index;
            final isCorrect = index == correct;

            Color background = AppTheme.cardColor;

            if (selectedAnswer != null && isCorrect) {
              background = Colors.green.shade800;
            } else if (isSelected && !isCorrect) {
              background = Colors.red.shade800;
            }

            return Card(
              color: background,
              child: ListTile(
                title: Text(
                  answers[index],
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppTheme.ivory),
                ),
                onTap: () => answerQuestion(index),
              ),
            );
          }),
          const Spacer(),
          if (selectedAnswer != null)
            ElevatedButton(
              onPressed: nextQuestion,
              child: Text(
                currentQuestion == questions.length - 1
                    ? 'عرض النتيجة'
                    : 'السؤال التالي',
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResult() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.emoji_events,
              color: AppTheme.gold,
              size: 90,
            ),
            const SizedBox(height: 20),
            const Text(
              'انتهى الاختبار!',
              style: TextStyle(
                color: AppTheme.ivory,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'نتيجتك: $score من ${questions.length}',
              style: const TextStyle(
                color: AppTheme.gold,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: restartQuiz,
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة الاختبار'),
            ),
          ],
        ),
      ),
    );
  }
}