


import 'package:salon_app/features/beauty_assistance/data/datasource/gemini_datasource.dart';
import 'package:salon_app/features/beauty_assistance/domain/repository/beauty_assistant_respository.dart';

class BeautyAssistantRepositoryImpl
    implements BeautyAssistantRepository {

  final BeautyAiDataSource dataSource;

  BeautyAssistantRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<String> sendMessage(String message) {
    return dataSource.sendMessage(message);
  }
}
