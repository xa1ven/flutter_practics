part of 'formats_bloc.dart';

@immutable
sealed class FormatsEvent {
  const FormatsEvent();
}

final class LoadFormatsEvent extends FormatsEvent {
  const LoadFormatsEvent();
}
