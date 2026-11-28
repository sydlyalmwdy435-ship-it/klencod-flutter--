
import 'package:flutter/material.dart';
import 'app_theme.dart';

class StoriesPage extends StatelessWidget {
  const StoriesPage({super.key});

  static const List<Map<String, String>> stories = [
    {
      'title': 'قصة آدم عليه السلام',
      'category': 'قصص الأنبياء',
      'content':
          'خلق الله آدم عليه السلام، وأمر الملائكة بالسجود له تكريمًا، ثم أسكنه الجنة. وتعلمنا قصته التوبة والرجوع إلى الله.',
      'reference': 'سورة البقرة، الآيات 30–39',
    },
    {
      'title': 'قصة نوح عليه السلام',
      'category': 'قصص الأنبياء',
      'content':
          'دعا نوح عليه السلام قومه إلى عبادة الله وحده زمنًا طويلًا، وصبر على دعوتهم، ثم أمره الله بصنع السفينة.',
      'reference': 'سورة هود، الآيات 25–49',
    },
    {
      'title': 'قصة إبراهيم عليه السلام',
      'category': 'قصص الأنبياء',
      'content':
          'دعا إبراهيم عليه السلام قومه إلى التوحيد، وحاجّهم بالحجة، وابتلاه الله فصبر، وجعل له ذكرًا حسنًا.',
      'reference': 'سورة الأنبياء، الآيات 51–70',
    },
    {
      'title': 'قصة يوسف عليه السلام',
      'category': 'قصص الأنبياء',
      'content':
          'مر يوسف عليه السلام بابتلاءات كثيرة، فصبر وثبت على الإيمان، ثم مكن الله له في الأرض وجمعه بأهله.',
      'reference': 'سورة يوسف',
    },
    {
      'title': 'قصة موسى عليه السلام',
      'category': 'قصص الأنبياء',
      'content':
          'أرسل الله موسى عليه السلام إلى فرعون، وأيده بالآيات، وأنجى الله موسى ومن معه من بني إسرائيل.',
      'reference': 'سورة القصص، وسورة طه',
    },
    {
      'title': 'قصة مريم عليها السلام',
      'category': 'قصص القرآن',
      'content':
          'اصطفى الله مريم عليها السلام، ورزقها عيسى عليه السلام آية للناس، وكانت مثالًا في العبادة والطاعة.',
      'reference': 'سورة مريم، وسورة آل عمران',
    },
    {
      'title': 'بداية نزول الوحي',
      'category': 'السيرة النبوية',
      'content':
          'بدأ نزول الوحي على النبي محمد ﷺ في غار حراء، وكانت أول الآيات نزولًا: اقرأ باسم ربك الذي خلق.',
      'reference': 'سورة العلق، الآيات 1–5',
    },
    {
      'title': 'الهجرة النبوية',
      'category': 'السيرة النبوية',
      'content':
          'هاجر النبي ﷺ من مكة إلى المدينة بأمر الله، وكانت الهجرة حدثًا عظيمًا في تاريخ الإسلام.',
      'reference': 'سورة التوبة، الآية 40',
    },
    {
      'title': 'أبو بكر الصديق رضي الله عنه',
      'category': 'قصص الصحابة',
      'content':
          'كان أبو بكر رضي الله عنه صاحب النبي ﷺ، ورافقه في الهجرة، وكان أول الخلفاء الراشدين.',
      'reference': 'سورة التوبة، الآية 40',
    },
    {
      'title': 'عمر بن الخطاب رضي الله عنه',
      'category': 'قصص الصحابة',
      'content':
          'كان عمر رضي الله عنه ثاني الخلفاء الراشدين، واشتهر بالعدل والقوة في الحق.',
      'reference': 'من سيرته في كتب التاريخ والتراجم',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('القصص والسيرة'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const Text(
            'قصص نتعلم منها الإيمان والصبر والأخلاق',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.gold,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          ...stories.map((story) {
            return Card(
              color: AppTheme.cardColor,
              child: ListTile(
                leading: const Icon(
                  Icons.menu_book,
                  color: AppTheme.gold,
                ),
                title: Text(
                  story['title']!,
                  style: const TextStyle(
                    color: AppTheme.ivory,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  story['category']!,
                  style: const TextStyle(color: AppTheme.gold),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: AppTheme.gold,
                  size: 17,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StoryDetailsPage(story: story),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class StoryDetailsPage extends StatelessWidget {
  final Map<String, String> story;

  const StoryDetailsPage({
    super.key,
    required this.story,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(story['title']!),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.auto_stories,
              color: AppTheme.gold,
              size: 65,
            ),
            const SizedBox(height: 25),
            Text(
              story['title']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.gold,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            Text(
              story['content']!,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: AppTheme.ivory,
                fontSize: 19,
                height: 2,
              ),
            ),
            const SizedBox(height: 25),
            const Divider(color: AppTheme.gold),
            const Text(
              'المصدر للاستزادة:',
              style: TextStyle(
                color: AppTheme.gold,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              story['reference']!,
              style: const TextStyle(
                color: AppTheme.ivory,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}