part of 'formats_bloc.dart';

@immutable
sealed class FormatsState {
  const FormatsState();
}

final class FormatsInitial extends FormatsState {
  const FormatsInitial();
}

final class FormatsLoading extends FormatsState {
  const FormatsLoading();
}

final class FormatsLoaded extends FormatsState {
  final List<ImageFormat> formats;
  const FormatsLoaded(this.formats);
}

final class FormatsError extends FormatsState {
  final String message;
  const FormatsError(this.message);
}
