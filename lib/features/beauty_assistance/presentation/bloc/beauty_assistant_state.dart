
import 'package:equatable/equatable.dart';

// Represents one message in the conversation.
class BeautyChatMessage extends Equatable {
  final String text;
  final bool isUser;

  const BeautyChatMessage({
    required this.text,
    required this.isUser,
  });

  @override
  List<Object?> get props => [text, isUser];
}

// Holds the complete chat screen state.
class BeautyAssistantState extends Equatable {
  final List<BeautyChatMessage> messages;
  final bool isLoading;
  final String? errorMessage;

  const BeautyAssistantState({
    this.messages = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  BeautyAssistantState copyWith({
    List<BeautyChatMessage>? messages,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return BeautyAssistantState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        messages,
        isLoading,
        errorMessage,
      ];
}
