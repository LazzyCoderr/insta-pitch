import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:glow_container/glow_container.dart';
import 'package:insta_pitch/ai_logic/ai_logic.dart';
import 'package:insta_pitch/utils/app_strings.dart';
import 'package:insta_pitch/utils/constants.dart';
import 'package:lottie/lottie.dart';

class AiGeneratedCoverLetterView extends StatefulWidget {
  final String freelancerName;
  final String? clientName;
  final String projectTitle;
  final String clientJobPost;
  final String freelancerExperience;
  final String? requiredSkills;

  const AiGeneratedCoverLetterView({
    super.key,
    required this.freelancerName,
    required this.clientName,
    required this.projectTitle,
    required this.clientJobPost,
    required this.freelancerExperience,
    this.requiredSkills,
  });

  @override
  State<AiGeneratedCoverLetterView> createState() =>
      _AiGeneratedCoverLetterViewState();
}

class _AiGeneratedCoverLetterViewState extends State<AiGeneratedCoverLetterView>
    with SingleTickerProviderStateMixin {
  String aiGeneratedCoverLetter = '';

  bool isGenerating = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      generateAIPitch();
    });
  }

  void generateAIPitch() async {
    setState(() {
      isGenerating = true;
    });
    final prompt = AppConstant.generateCoverLetterPrompt(
      freelancerName: widget.freelancerName,
      clientName: widget.clientName,
      projectTitle: widget.projectTitle,
      clientJobPost: widget.clientJobPost,
      freelancerExperience: widget.freelancerExperience,
      requiredSkills: widget.requiredSkills,
    );
    aiGeneratedCoverLetter =
        (await AITools.aiGeneratedPitch(
          prompt,
        )).choices!.first.message!.content ??
        '';
    setState(() {
      aiGeneratedCoverLetter = aiGeneratedCoverLetter.trim();
      isGenerating = false;
      print('AI Generated Cover Letter: $aiGeneratedCoverLetter');
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: Icon(Icons.close_rounded),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          if (!isGenerating) ...[
            const SizedBox(height: 24),
            TextButton(
              onPressed: () async {
                await Clipboard.setData(
                  ClipboardData(text: aiGeneratedCoverLetter),
                );

                const snackBar = SnackBar(
                  content: Text(AppString.coverLetterCopied),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.transparent),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              child: Text(
                AppString.copyCoverLetter,
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ] else
            const Offstage(),

          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppString.yourWinningCoverLetter,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              if (isGenerating)
                Text(
                  AppString.aiGeneratingCoverLetter,
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                )
              else ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: GlowContainer(
                    glowRadius: 10,
                    gradientColors: [Colors.blue, Colors.purple, Colors.pink],
                    rotationDuration: Duration(seconds: 5),
                    glowLocation: GlowLocation.both,
                    containerOptions: ContainerOptions(
                      height: MediaQuery.of(context).size.height * 0.6,
                      width: MediaQuery.of(context).size.width,
                      borderRadius: 16,
                      backgroundColor: Colors.black,
                      borderSide: BorderSide(width: 1.0, color: Colors.black),
                    ),
                    transitionDuration: Duration(milliseconds: 300),
                    showAnimatedBorder: true,
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        aiGeneratedCoverLetter,
                        style: const TextStyle(
                          fontSize: 18.0,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: Lottie.asset(
                    'assets/jsons/output.json',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
