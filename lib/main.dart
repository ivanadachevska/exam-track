import 'package:material_ui/material_ui.dart';
import 'screens/home.dart';
import 'screens/details.dart';
import 'models/exam_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Распоред за испити - 231077',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF285844),
        ),
        scaffoldBackgroundColor: const Color(0xFFF9FBF7),
        useMaterial3: true,
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const Home(),

        '/details': (context) {
          final exam =
              ModalRoute.of(context)!.settings.arguments as Exam;

          return DetailsPage(exam: exam);
        },
      },
    );
  }
}