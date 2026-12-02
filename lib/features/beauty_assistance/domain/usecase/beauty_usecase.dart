
import 'package:salon_app/features/beauty_assistance/domain/repository/beauty_assistant_respository.dart';



class SendBeautyMessage {
  final BeautyAssistantRepository repository;

  SendBeautyMessage({
    required this.repository,
  });

  Future<String> call(String message) {
    return repository.sendMessage(message);
  }
}
