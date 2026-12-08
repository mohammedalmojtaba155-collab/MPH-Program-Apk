import 'package:flutter/material.dart';
import 'data/curriculum.dart';

void main() => runApp(const MphAcademyApp());

const navy = Color(0xFF102B3A);
const teal = Color(0xFF1A9B91);
const mist = Color(0xFFF3F7F8);

class MphAcademyApp extends StatelessWidget {
  const MphAcademyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'MPH Academy',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: mist,
          colorScheme: ColorScheme.fromSeed(seedColor: teal, primary: teal),
          appBarTheme: const AppBarTheme(backgroundColor: mist, foregroundColor: navy),
          cardTheme: CardThemeData(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
        ),
        home: const HomeShell(),
      );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int selected = 0;
  final pages = const [HomePage(), CurriculumPage(), QuizPage(), ResourcesPage()];
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(child: IndexedStack(index: selected, children: pages)),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selected,
          onDestinationSelected: (value) => setState(() => selected = value),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Subjects'),
            NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'Quizzes'),
            NavigationDestination(icon: Icon(Icons.local_library_outlined), selectedIcon: Icon(Icons.local_library), label: 'Library'),
          ],
        ),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(children: [
            Container(width: 46, height: 46, decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.health_and_safety, color: Colors.white)),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('MPH ACADEMY', style: TextStyle(color: teal, fontWeight: FontWeight.w800, letterSpacing: 1.4)), Text('Learn. Practice. Improve.', style: TextStyle(color: navy, fontSize: 18, fontWeight: FontWeight.w700))])),
            const CircleAvatar(backgroundColor: Color(0xFFDCEFED), child: Icon(Icons.person_outline, color: navy)),
          ]),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [navy, Color(0xFF1C5260)]), borderRadius: BorderRadius.circular(24)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('YOUR PUBLIC HEALTH LEARNING HUB', style: TextStyle(color: Color(0xFF9FE2D9), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              SizedBox(height: 10), Text('Master the science\nof population health.', style: TextStyle(color: Colors.white, fontSize: 25, height: 1.15, fontWeight: FontWeight.bold)),
              SizedBox(height: 12), Text('Lectures • Videos • Quizzes • Revision', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 22),
          const SectionHeading('Continue learning', 'Pick up where you left off'),
          Card(child: ListTile(leading: const CircleAvatar(backgroundColor: Color(0xFFE1F3F0), child: Icon(Icons.menu_book, color: teal)), title: const Text('Concepts of Public Health', style: TextStyle(fontWeight: FontWeight.w700)), subtitle: const Text('PTH 601 • Learning module'), trailing: const Icon(Icons.arrow_forward_ios, size: 16), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SubjectDetailPage(subject: curriculum.first))))),
          const SizedBox(height: 20),
          const SectionHeading('Explore the academy', 'Your learning tools'),
          const Row(children: [
            Expanded(child: FeatureTile(icon: Icons.play_circle_outline, title: 'Video lessons', subtitle: 'Visual explanations')),
            SizedBox(width: 12), Expanded(child: FeatureTile(icon: Icons.fact_check_outlined, title: 'Practice tests', subtitle: 'Check your knowledge')),
          ]),
          const SizedBox(height: 12),
          const Row(children: [
            Expanded(child: FeatureTile(icon: Icons.offline_pin_outlined, title: 'Offline study', subtitle: 'Saved learning materials')),
            SizedBox(width: 12), Expanded(child: FeatureTile(icon: Icons.auto_stories_outlined, title: 'Study library', subtitle: 'Notes and references')),
          ]),
          const SizedBox(height: 20),
          const Text('Curriculum status: provisional academic mapping', style: TextStyle(color: Colors.black54, fontSize: 12)),
        ],
      );
}

class CurriculumPage extends StatelessWidget {
  const CurriculumPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Curriculum', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 6), const Text('UMST Public and Tropical Health foundation • provisional', style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 18),
        for (final semester in [1, 2, 3]) ...[
          SectionHeading('Semester $semester', semester == 3 ? 'Research and dissertation' : 'Core taught modules'),
          const SizedBox(height: 8),
          for (final subject in curriculum.where((s) => s.semester == semester))
            Card(child: ListTile(
              leading: CircleAvatar(backgroundColor: const Color(0xFFE1F3F0), child: Text(subject.code.replaceAll(RegExp('[^0-9]'), '').substring(0, 2), style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 11))),
              title: Text(subject.title, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('${subject.code} • ${subject.credits == 0 ? 'Supplementary' : '${subject.credits} credit hours'}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SubjectDetailPage(subject: subject))),
            )),
          const SizedBox(height: 12),
        ],
      ]);
}

class SubjectDetailPage extends StatelessWidget {
  final Subject subject;
  const SubjectDetailPage({super.key, required this.subject});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(subject.code)),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Text(subject.title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 8), Text('Semester ${subject.semester} • ${subject.credits} credit hours', style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 20),
          const Text('Learning sections', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          for (final item in const [('Lecture notes', Icons.description_outlined), ('Explanatory videos', Icons.play_circle_outline), ('Revision summary', Icons.summarize_outlined), ('Practice quiz', Icons.quiz_outlined), ('References', Icons.library_books_outlined)])
            Card(child: ListTile(leading: Icon(item.$2, color: teal), title: Text(item.$1), trailing: const Icon(Icons.lock_outline, size: 16), subtitle: const Text('Content will be added in the content-production phase.'))),
          const SizedBox(height: 12),
          const Text('This is a prototype subject page. Locked items are placeholders, not available course materials.', style: TextStyle(color: Colors.black54, fontSize: 12)),
        ]),
      );
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});
  @override
  State<QuizPage> createState() => _QuizPageState();
}
class _QuizPageState extends State<QuizPage> {
  int? answer;
  bool submitted = false;
  final options = ['The study of health only in hospitals', 'The science and art of preventing disease and promoting health in populations', 'The treatment of individual patients only', 'The study of medicines'];
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Knowledge check', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 6), const Text('Sample question • Concepts of Public Health'),
        const SizedBox(height: 20),
        Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Which statement best describes public health?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          for (int i = 0; i < options.length; i++) RadioListTile<int>(contentPadding: EdgeInsets.zero, value: i, groupValue: answer, onChanged: submitted ? null : (v) => setState(() => answer = v), title: Text(options[i])),
          const SizedBox(height: 8),
          FilledButton(onPressed: answer == null || submitted ? null : () => setState(() => submitted = true), child: const Text('Check answer')),
          if (submitted) ...[
            const SizedBox(height: 12),
            Text(answer == 1 ? 'Correct! Public health focuses on protecting and improving the health of populations.' : 'Not quite. The correct answer is option B: public health focuses on preventing disease and promoting health at population level.', style: TextStyle(color: answer == 1 ? Colors.green.shade800 : Colors.deepOrange.shade800, fontWeight: FontWeight.w600)),
            TextButton(onPressed: () => setState(() { answer = null; submitted = false; }), child: const Text('Try again')),
          ],
        ]))),
        const Text('Demonstration question only. A reviewed, curriculum-aligned question bank will be developed separately.', style: TextStyle(color: Colors.black54, fontSize: 12)),
      ]);
}

class ResourcesPage extends StatelessWidget {
  const ResourcesPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Learning library', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 6), const Text('Resources will be curated, reviewed and added by subject.'),
        const SizedBox(height: 18),
        for (final row in const [('Lecture notes and PDFs', Icons.picture_as_pdf_outlined), ('Video library', Icons.video_library_outlined), ('Flashcards', Icons.style_outlined), ('Scientific references', Icons.science_outlined), ('Downloaded materials', Icons.download_for_offline_outlined)])
          Card(child: ListTile(leading: Icon(row.$2, color: teal), title: Text(row.$1), subtitle: const Text('Coming in a later development phase'), trailing: const Icon(Icons.chevron_right))),
      ]);
}

class SectionHeading extends StatelessWidget {
  final String title; final String subtitle;
  const SectionHeading(this.title, this.subtitle, {super.key});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: navy)), Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54))]);
}

class FeatureTile extends StatelessWidget {
  final IconData icon; final String title; final String subtitle;
  const FeatureTile({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: teal, size: 26), const SizedBox(height: 12), Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: navy)), Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.black54))])));
}
