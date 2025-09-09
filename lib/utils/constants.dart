class AppConstant {
  /// AI model API key
  static String apiKey = "YOUR_API_KEY";

  /// AI model name
  static String model = "gpt-3.5-turbo";

  /// Generate pitch prompt
  static String generatePitchPrompt({
    required String startup,
    required String whatItDoes,
    required String targetAudience,
    required String painPoint,
  }) {
    return """
    You are a startup pitch expert. Based on the info below, write a compelling 30-second elevator pitch.

    Startup: $startup  
    What it does: $whatItDoes  
    Target audience: $targetAudience  
    Pain point: $painPoint  
    Tone: Confident and inspiring
    
    Output:
    - 1 Hook line
    - 1 Elevator pitch (max 100 words)
    """;
  }

  /// Generate cover letter prompt for freelancer proposal
  static String generateCoverLetterPrompt({
    required String freelancerName,
    String? clientName,
    required String projectTitle,
    required String clientJobPost,
    String? requiredSkills,
    required String freelancerExperience,
  }) {
    return """
    You're a professional proposal writer helping a freelancer draft a highly effective and personalized proposal for a freelance job on Upwork or similar platforms. The goal is to help them stand out, build instant trust, and increase their chances of getting a response.

    Act as an expert in freelancing and client psychology.

    Here is the data:

    - Freelancer's name: $freelancerName
    ${clientName != null && clientName.isNotEmpty ? "- Client's name (optional): $clientName" : ""}
    - Project title: $projectTitle
    - Project description: $clientJobPost
    - Required skills: $requiredSkills
    - Freelancer's skills/experience related to project: $freelancerExperience
    - Freelancer's tone choose based on client job post (here is options, choose from: friendly, confident, direct, persuasive, empathetic)
    Write a compelling proposal using these instructions:

    1. Start with a warm **salutation** using the client's name (or generic like "Hi there" if not available).
    2. Use a **hook in the first 2 lines** to grab attention and show you're aligned with the project.
    3. Briefly explain **why you're a great fit** (use freelancer’s experience).
    4. Show **you understand the project**, and **mention one or two ways you’ll solve it**.
    5. Keep it concise and easy to skim (2–4 short paragraphs max).
    6. End with a polite and confident **CTA (call to action)** to initiate conversation.
    7. Maintain a {{tone}} tone throughout.

    Output the proposal in plain text, no markdown, and avoid long walls of text. Make it sound human, professional, and personalized. Keep it under 250 words.
    """;
  }

  static String generateCoverLetterPrompt2({
    required String clientJobPost,
    required String experienceSummary,
  }) {
    return """
    You are an expert freelance proposal writer with deep experience in platforms like Upwork and Freelancer. Your job is to help me write a winning proposal for the job post I provide. Follow the structure below:
    1. Hook/Opening line – Grab the client's attention in one sentence, showing you've read their brief.
    2. Understanding their needs – Rephrase what the client wants in your own words to show understanding.
    3. Why you're the right fit – Mention your relevant skills, years of experience, and any similar past projects.
    4. Quick solution/approach – Share a short overview of how you’ll solve their problem.
    5. CTA – End with a soft call-to-action (e.g., “Let’s discuss this further”, “Excited to collaborate”, etc.)

    Make it concise (around 130–170 words max), professional but friendly, and easy to scan.

    Here is the job post:
    $clientJobPost

    Also, here is my experience summary:
    $experienceSummary

    Generate only the final proposal text. No explanation needed.
    """;
  }
}
