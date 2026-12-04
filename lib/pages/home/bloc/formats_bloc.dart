import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/formats_repository.dart';
import '../../../models/image_format.dart';

part 'formats_event.dart';
part 'formats_state.dart';

@injectable
class FormatsBloc extends Bloc<FormatsEvent, FormatsState> {
  final FormatsRepository repository;

  // Начальное состояние
  FormatsBloc(this.repository) : super(const FormatsInitial()) {
    on<LoadFormatsEvent>(_onLoadFormats);
  }

  Future<void> _onLoadFormats(
    LoadFormatsEvent event,
    Emitter<FormatsState> emit,
  ) async {
    emit(const FormatsLoading());
    try {
      final formats = await repository.fetchFormats();
      emit(FormatsLoaded(formats));
    } catch (e) {
      debugPrint('Ошибка загрузки форматов: $e');
      emit(const FormatsError('Не удалось загрузить данные'));
    }
  }
}
