import 'package:flutter/material.dart';
import 'package:insta_pitch/utils/app_strings.dart';
import 'package:insta_pitch/widgets/gradient_border_button.dart';

import 'ai_generated_pitch_view.dart';

class PitchFormView extends StatefulWidget {
  const PitchFormView({super.key});

  @override
  State<PitchFormView> createState() => _PitchFormViewState();
}

class _PitchFormViewState extends State<PitchFormView> {
  final _formKey = GlobalKey<FormState>();
  final _startupController = TextEditingController();
  final _whatItDoesController = TextEditingController();
  final _targetAudienceController = TextEditingController();
  final _painPointController = TextEditingController();

  final _startupFocusNode = FocusNode();
  final _whatItDoesFocusNode = FocusNode();
  final _targetAudienceFocusNode = FocusNode();
  final _painPointFocusNode = FocusNode();

  @override
  void dispose() {
    _startupController.dispose();
    _whatItDoesController.dispose();
    _targetAudienceController.dispose();
    _painPointController.dispose();
    _startupFocusNode.dispose();
    _whatItDoesFocusNode.dispose();
    _targetAudienceFocusNode.dispose();
    _painPointFocusNode.dispose();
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
            Text(AppString.enterYourDetails, style: TextStyle(fontSize: 14)),
            const SizedBox(height: 32),
            Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Startup/Product Name Field
                  TextFormField(
                    focusNode: _startupFocusNode,
                    controller: _startupController,
                    decoration: InputDecoration(
                      hintText: AppString.enterYourStartupProductName,
                      labelText: AppString.startupProduct,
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
                        return AppString.startupProductError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  /// What it does Field
                  TextFormField(
                    focusNode: _whatItDoesFocusNode,
                    controller: _whatItDoesController,
                    decoration: InputDecoration(
                      hintText: AppString.whatItDoes,
                      labelText: AppString.whatItDoes,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ),
                    maxLines: 2,
                    textInputAction: TextInputAction.next,
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                    validator: (String? name) {
                      if (name!.isEmpty) {
                        return AppString.whatItDoesError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  /// Target audience description Field
                  TextFormField(
                    focusNode: _targetAudienceFocusNode,
                    controller: _targetAudienceController,
                    decoration: InputDecoration(
                      hintText: AppString.enterYourTargetAudience,
                      labelText: AppString.targetAudience,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ),
                    maxLines: 2,
                    textInputAction: TextInputAction.next,
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                    validator: (String? name) {
                      if (name!.isEmpty) {
                        return AppString.targetAudienceError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  /// Pain point it solves Field
                  TextFormField(
                    focusNode: _painPointFocusNode,
                    controller: _painPointController,
                    decoration: InputDecoration(
                      hintText: AppString.enterPainPoint,
                      labelText: AppString.painPoint,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ),
                    maxLines: 2,
                    textInputAction: TextInputAction.done,
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                    validator: (String? name) {
                      if (name!.isEmpty) {
                        return AppString.painPointError;
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 24),
                  GradientBorderButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pop(context);

                        /// Navigate to AI Generated Pitch View with the form data
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AiGeneratedPitchView(
                              startup: _startupController.text,
                              whatItDoes: _whatItDoesController.text,
                              targetAudience: _targetAudienceController.text,
                              painPoint: _painPointController.text,
                            ),
                          ),
                        );
                      }
                    },
                    colors: [
                      Color(0xFF03001e),
                      Color(0xFF642B73),
                      Color(0xFF4286f4),
                    ],
                    child: Text(
                      AppString.generatePitch,
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
