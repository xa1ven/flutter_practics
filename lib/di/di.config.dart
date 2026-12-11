// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_application_1/data/format_database.dart' as _i683;
import 'package:flutter_application_1/data/formats_repository.dart' as _i501;
import 'package:flutter_application_1/pages/home/bloc/formats_bloc.dart'
    as _i923;
import 'package:flutter_application_1/theme/theme_cubit.dart' as _i450;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i450.ThemeCubit>(() => _i450.ThemeCubit());
    gh.lazySingleton<_i683.AppDatabase>(() => _i683.AppDatabase());
    gh.lazySingleton<_i501.FormatsRepository>(
      () => _i501.FormatsRepository(gh<_i683.AppDatabase>()),
    );
    gh.factory<_i923.FormatsBloc>(
      () => _i923.FormatsBloc(gh<_i501.FormatsRepository>()),
    );
    return this;
  }
}
