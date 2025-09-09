class AIResponseModel {
  final String? id;
  final String? provider;
  final String? model;
  final String? object;
  final int? created;
  final List<Choices>? choices;
  final Usage? usage;

  const AIResponseModel({
    this.id,
    this.provider,
    this.model,
    this.object,
    this.created,
    this.choices,
    this.usage,
  });

  factory AIResponseModel.fromJson(Map<String, dynamic> json) {
    return AIResponseModel(
      id: json['id'],
      provider: json['provider'],
      model: json['model'],
      object: json['object'],
      created: json['created'],
      choices: (json['choices'] as List?)
          ?.map((item) => Choices.fromJson(item))
          .toList(),
      usage: json['usage'] != null ? Usage.fromJson(json['usage']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['provider'] = provider;
    data['model'] = model;
    data['object'] = object;
    data['created'] = created;
    if (choices != null) {
      data['choices'] = choices!.map((v) => v.toJson()).toList();
    }
    if (usage != null) {
      data['usage'] = usage!.toJson();
    }
    return data;
  }
}

class Choices {
  final String? finishReason;
  final String? nativeFinishReason;
  final int? index;
  final Message? message;

  const Choices({
    this.finishReason,
    this.nativeFinishReason,
    this.index,
    this.message,
  });

  factory Choices.fromJson(Map<String, dynamic> json) {
    return Choices(
      finishReason: json['finish_reason'],
      nativeFinishReason: json['native_finish_reason'],
      index: json['index'],
      message: json['message'] != null
          ? Message.fromJson(json['message'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['finish_reason'] = finishReason;
    data['native_finish_reason'] = nativeFinishReason;
    data['index'] = index;
    if (message != null) {
      data['message'] = message!.toJson();
    }
    return data;
  }
}

class Message {
  final String? role;
  final String? content;

  const Message({this.role, this.content});

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(role: json['role'], content: json['content']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['role'] = role;
    data['content'] = content;
    return data;
  }
}

class Usage {
  final int? promptTokens;
  final int? completionTokens;
  final int? totalTokens;
  final PromptTokensDetails? promptTokensDetails;
  final CompletionTokensDetails? completionTokensDetails;

  const Usage({
    this.promptTokens,
    this.completionTokens,
    this.totalTokens,
    this.promptTokensDetails,
    this.completionTokensDetails,
  });

  factory Usage.fromJson(Map<String, dynamic> json) {
    return Usage(
      promptTokens: json['prompt_tokens'],
      completionTokens: json['completion_tokens'],
      totalTokens: json['total_tokens'],
      promptTokensDetails: json['prompt_tokens_details'] != null
          ? PromptTokensDetails.fromJson(json['prompt_tokens_details'])
          : null,
      completionTokensDetails: json['completion_tokens_details'] != null
          ? CompletionTokensDetails.fromJson(json['completion_tokens_details'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['prompt_tokens'] = promptTokens;
    data['completion_tokens'] = completionTokens;
    data['total_tokens'] = totalTokens;
    if (promptTokensDetails != null) {
      data['prompt_tokens_details'] = promptTokensDetails!.toJson();
    }
    if (completionTokensDetails != null) {
      data['completion_tokens_details'] = completionTokensDetails!.toJson();
    }
    return data;
  }
}

class PromptTokensDetails {
  final int? cachedTokens;

  const PromptTokensDetails({this.cachedTokens});

  factory PromptTokensDetails.fromJson(Map<String, dynamic> json) {
    return PromptTokensDetails(cachedTokens: json['cached_tokens']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cached_tokens'] = cachedTokens;
    return data;
  }
}

class CompletionTokensDetails {
  final int? reasoningTokens;

  const CompletionTokensDetails({this.reasoningTokens});

  factory CompletionTokensDetails.fromJson(Map<String, dynamic> json) {
    return CompletionTokensDetails(reasoningTokens: json['reasoning_tokens']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reasoning_tokens'] = reasoningTokens;
    return data;
  }
}
