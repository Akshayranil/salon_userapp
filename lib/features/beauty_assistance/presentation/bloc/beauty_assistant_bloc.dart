
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salon_app/features/beauty_assistance/domain/usecase/beauty_usecase.dart';
import 'beauty_assistant_event.dart';
import 'beauty_assistant_state.dart';

class BeautyAssistantBloc
    extends Bloc<BeautyAssistantEvent, BeautyAssistantState> {
  final SendBeautyMessage sendBeautyMessage;

  BeautyAssistantBloc({
    required this.sendBeautyMessage,
  }) : super(const BeautyAssistantState()) {
    on<SendBeautyMessageEvent>(_onSendMessage);
  }

  Future<void> _onSendMessage(
    SendBeautyMessageEvent event,
    Emitter<BeautyAssistantState> emit,
  ) async {
    // Add the user's message to the conversation.
    final updatedMessages = [
      ...state.messages,
      BeautyChatMessage(
        text: event.message,
        isUser: true,
      ),
    ];

    // Show the user's message and loading indicator.
    emit(
      state.copyWith(
        messages: updatedMessages,
        isLoading: true,
        clearError: true,
      ),
    );

    try {
      // Send the message to Gemini through our use case.
      final response = await sendBeautyMessage(event.message);

      // Add Gemini's response without losing previous messages.
      emit(
        state.copyWith(
          messages: [
            ...updatedMessages,
            BeautyChatMessage(
              text: response,
              isUser: false,
            ),
          ],
          isLoading: false,
        ),
      );
    } catch (e) {
      // Preserve the conversation and display the error.
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
