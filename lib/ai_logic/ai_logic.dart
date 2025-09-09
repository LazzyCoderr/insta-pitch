import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:insta_pitch/models/ai_response_model.dart';
import 'package:insta_pitch/utils/constants.dart';

class AITools {
  /// implement ai logic here
  static Future<AIResponseModel> aiGeneratedPitch(String pitchPrompt) async {
    final requestBody = {
      "model": AppConstant.model,
      "messages": [
        {"role": "user", "content": pitchPrompt},
      ],
    };

    final Uri url = Uri.parse('https://openrouter.ai/api/v1/chat/completions');
    final response = await http.post(
      url,
      body: jsonEncode(requestBody),
      headers: {
        "Authorization": "Bearer ${AppConstant.apiKey}",
        'Content-type': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      // Handle successful response
      final responseBody = jsonDecode(response.body);
      print('Response: $responseBody');
      // You can parse the responseBody to extract the generated pitch
      // and use it as needed in your application.
      return AIResponseModel.fromJson(responseBody as Map<String, dynamic>);
    } else {
      // Handle error response
      print('Error: ${response.statusCode} - ${response.body}');
      throw Exception('Failed to generate AI pitch');
    }
  }
}
