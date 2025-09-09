import 'package:flutter/material.dart';
import 'package:insta_pitch/modules/cover_letter_form_view.dart';
import 'package:insta_pitch/utils/app_strings.dart';
import 'package:insta_pitch/widgets/gradient_border_button.dart';

import 'modules/pitch_form_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppString.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: 'Lexend',
        scaffoldBackgroundColor: Colors.black,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
          bodySmall: TextStyle(color: Colors.white54),
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  /// ai generated pitch button gradient colors
  List<Color> colors = [
    Color(0xFF03001e),
    Color(0xFF642B73),
    Color(0xFF4286f4),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(50),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppString.welcomeTo,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Image.asset('assets/images/app_logo.png', width: 200),
              const SizedBox(height: 16),
              Text(
                AppString.aiPitchGeneratorDescription,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              GradientBorderButton(
                onPressed: () {
                  showPitchGenerateOptionSheet(context);
                },
                colors: colors,
                child: Text(
                  AppString.letsStart,
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showPitchGenerateOptionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext sheetContext) {
        return Container(
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black54,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
            border: Border.all(color: Colors.white, width: 1.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// sheet drag line
              Container(
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                AppString.choosePitchType,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: Text(
                  AppString.startupProductPitch,
                  style: TextStyle(color: Colors.white),
                ),
                leading: Icon(Icons.business, color: Colors.white),
                onTap: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PitchFormView()),
                  );
                },
              ),
              ListTile(
                title: Text(
                  AppString.aiGeneratedCoverLetter,
                  style: TextStyle(color: Colors.white),
                ),
                leading: Icon(Icons.article, color: Colors.white),
                onTap: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CoverLetterFormView(),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
