
import 'package:equatable/equatable.dart';

abstract class BeautyAssistantEvent extends Equatable {
  const BeautyAssistantEvent();

  @override
  List<Object?> get props => [];
}

class SendBeautyMessageEvent extends BeautyAssistantEvent {
  final String message;

  const SendBeautyMessageEvent(this.message);

  @override
  List<Object?> get props => [message];
}
