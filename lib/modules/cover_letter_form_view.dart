import 'package:flutter/material.dart';
import 'package:insta_pitch/modules/ai_generated_cover_letter_view.dart';
import 'package:insta_pitch/utils/app_strings.dart';
import 'package:insta_pitch/utils/data_provider.dart';
import 'package:insta_pitch/widgets/gradient_border_button.dart';

class CoverLetterFormView extends StatefulWidget {
  const CoverLetterFormView({super.key});

  @override
  _CoverLetterFormViewState createState() => _CoverLetterFormViewState();
}

class _CoverLetterFormViewState extends State<CoverLetterFormView> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _clientNameController = TextEditingController();
  final _projectTitleController = TextEditingController();
  final _experienceController = TextEditingController();
  final _coverLetterController = TextEditingController();
  final _freelancerExperienceController = TextEditingController();

  final _nameFocusNode = FocusNode();
  final _clientNameFocusNode = FocusNode();
  final _projectTitleFocusNode = FocusNode();
  final _experienceFocusNode = FocusNode();
  final _coverLetterFocusNode = FocusNode();
  final _freelancerExperienceFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _nameController.text = AppDataProvider.userName;
    _clientNameController.text = AppDataProvider.clientName;
    _projectTitleController.text = AppDataProvider.projectTitle;
    _experienceController.text = AppDataProvider.experience;
    _freelancerExperienceController.text = AppDataProvider.freelancerExperience;
    _coverLetterController.text = AppDataProvider.coverLetter;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _experienceController.dispose();
    _coverLetterController.dispose();
    _nameFocusNode.dispose();
    _experienceFocusNode.dispose();
    _coverLetterFocusNode.dispose();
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
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppString.welcomeToInstaPitch,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 6),
            Text(
              AppString.enterDetailsForCoverLetter,
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 32),
            Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Name field
                  TextFormField(
                    controller: _nameController,
                    focusNode: _nameFocusNode,
                    decoration: InputDecoration(
                      hintText: AppString.enterYourName,
                      labelText: AppString.name,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ),
                    maxLength: 15,
                    textInputAction: TextInputAction.next,
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                    validator: (String? name) {
                      if (name!.isEmpty) {
                        return AppString.nameIsRequired;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  /// Client name field
                  TextFormField(
                    controller: _clientNameController,
                    focusNode: _clientNameFocusNode,
                    decoration: InputDecoration(
                      hintText: AppString.enterYourClientName,
                      labelText: AppString.clientName,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ),
                    maxLength: 15,
                    textInputAction: TextInputAction.next,
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                  ),
                  const SizedBox(height: 16),

                  /// Project title field
                  TextFormField(
                    controller: _projectTitleController,
                    focusNode: _projectTitleFocusNode,
                    decoration: InputDecoration(
                      hintText: AppString.enterYourProjectTitle,
                      labelText: AppString.projectTitle,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ),
                    textInputAction: TextInputAction.next,
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                    validator: (String? title) {
                      if (title!.isEmpty) {
                        return AppString.projectTitleError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  /// your experience, skills, and expertise Field
                  TextFormField(
                    controller: _experienceController,
                    focusNode: _experienceFocusNode,
                    decoration: InputDecoration(
                      hintText: AppString.enterYourSkillsAndExpertise,
                      labelText: AppString.skillsAndExpertise,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ),
                    maxLines: 2,
                    textInputAction: TextInputAction.next,
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                    validator: (String? experience) {
                      if (experience!.isEmpty) {
                        return AppString.skillsAndExpertiseError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  /// Freelancer's experience field
                  TextFormField(
                    controller: _freelancerExperienceController,
                    focusNode: _freelancerExperienceFocusNode,
                    decoration: InputDecoration(
                      hintText: AppString.enterYourFreelancerExperience,
                      labelText: AppString.freelancerExperience,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ),
                    textInputAction: TextInputAction.next,
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                    validator: (String? experience) {
                      if (experience!.isEmpty) {
                        return AppString.freelancerExperienceError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  /// Cover Letter Field
                  TextFormField(
                    controller: _coverLetterController,
                    focusNode: _coverLetterFocusNode,
                    decoration: InputDecoration(
                      hintText: AppString.enterYourProposal,
                      labelText: AppString.clientJobPost,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ),
                    maxLines: 10,
                    textInputAction: TextInputAction.done,
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                    validator: (String? proposal) {
                      if (proposal!.isEmpty) {
                        return AppString.clientJobPostError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  GradientBorderButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return AiGeneratedCoverLetterView(
                                freelancerName: _nameController.text,
                                clientName: _clientNameController.text,
                                projectTitle: _projectTitleController.text,
                                clientJobPost: _coverLetterController.text,
                                freelancerExperience:
                                    _freelancerExperienceController.text,
                                requiredSkills: _experienceController.text,
                              );
                            },
                          ),
                        );

                        /// Navigate to AI Generated Pitch View with the form data
                      }
                    },
                    colors: [
                      Color(0xFF03001e),
                      Color(0xFF642B73),
                      Color(0xFF4286f4),
                    ],
                    child: Text(
                      AppString.generateCoverLetter,
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
