import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/data/format_database.dart';
import 'package:flutter_application_1/data/formats_repository.dart';
import 'package:flutter_application_1/di/di.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/pages/detail_page.dart';
import 'package:flutter_application_1/pages/home/bloc/formats_bloc.dart';
import 'package:flutter_application_1/pages/home/home_page.dart';
import 'package:flutter_application_1/pages/loading_page.dart';
import 'package:flutter_application_1/pages/login_page.dart';
import 'package:flutter_application_1/pages/profile_page.dart';
import 'package:flutter_application_1/pages/register_page.dart';
import 'package:flutter_application_1/routes.dart';

// Поле ввода по тексту подсказки (hintText)
Finder field(String hint) => find.widgetWithText(TextFormField, hint);

// Приложение с маршрутами из main.dart, но с другим стартовым экраном
// (вместо заставки пустой экран, чтобы не ждать 4 секунды в каждом тесте)
Widget app(String initialRoute) => MaterialApp(
      initialRoute: initialRoute,
      routes: {
        '/': (context) => const SizedBox(),
        Routes.login: (context) => const LoginPage(),
        Routes.register: (context) => const RegisterPage(),
        Routes.home: (context) => const ImageFormatsPage(),
        Routes.detail: (context) => const DetailPage(),
        Routes.profile: (context) => const ProfilePage(),
      },
    );

// Задает размер окна теста
void setScreenSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  late AppDatabase db;

  setUp(() async {
    await getIt.reset();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    getIt.registerLazySingleton<AppDatabase>(() => db);
    getIt.registerLazySingleton<FormatsRepository>(
      () => FormatsRepository(getIt()),
    );
    getIt.registerFactory<FormatsBloc>(() => FormatsBloc(getIt()));
  });

  tearDown(() async {
    await db.close();
    await getIt.reset();
  });

  test('FormatsRepository performs CRUD operations against Drift DB', () async {
    final repo = getIt<FormatsRepository>();

    // Initial seed from MigrationStrategy.onCreate
    final initial = await repo.fetchFormats();
    expect(initial.length, 6);
    expect(initial.first.name, 'JPEG');
    expect(initial.first.asset, 'assets/images/format_jpeg.jpeg');

    // Create
    final newId = await repo.insertFormat(
      name: 'AVIF',
      description: 'Современный формат на базе AV1',
      details: 'AVIF обеспечивает высокое сжатие при сохранении качества.',
      iconName: 'image',
      asset: 'assets/images/format_webp.webp',
    );
    final inserted = await repo.getFormatById(newId);
    expect(inserted, isNotNull);
    expect(inserted!.name, 'AVIF');

    // Update
    await repo.updateFormat(id: newId, name: 'AVIF Updated');
    final updated = await repo.getFormatById(newId);
    expect(updated!.name, 'AVIF Updated');

    // Delete
    await repo.deleteFormat(newId);
    expect(await repo.getFormatById(newId), isNull);
    expect((await repo.fetchFormats()).length, 6);
  });

  testWidgets('Splash screen is replaced by login after 4 seconds',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(LoadingPage), findsOneWidget);
    expect(find.text('ФОРМАТЫ ИЗОБРАЖЕНИЙ'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    expect(find.byType(LoginPage), findsNothing);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(LoadingPage), findsNothing);

    // заставка заменена, вернуться на нее нельзя
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    expect(navigator.canPop(), isFalse);
  });

  testWidgets('Home: horizontal images, cards open detail page and back',
      (WidgetTester tester) async {
    setScreenSize(tester, const Size(400, 900));
    await tester.pumpWidget(app(Routes.home));
    await tester.pumpAndSettle();

    expect(find.text('Форматы изображений'), findsOneWidget);

    // Горизонтальный список картинок со скругленными углами
    final horizontalList = find.byWidgetPredicate(
      (w) => w is ListView && w.scrollDirection == Axis.horizontal,
    );
    expect(horizontalList, findsOneWidget);
    expect(
      find.descendant(of: horizontalList, matching: find.byType(ClipRRect)),
      findsWidgets,
    );

    // Узкий экран - карточки в один столбец (ListView), без сетки
    expect(find.byType(GridView), findsNothing);
    expect(find.byType(Card), findsNWidgets(6));

    // Нажатие на карточку открывает экран детализации
    final pngCard = find.widgetWithText(Card, 'PNG');
    await tester.ensureVisible(pngCard);
    await tester.tap(pngCard);
    await tester.pumpAndSettle();
    expect(find.byType(DetailPage), findsOneWidget);
    expect(find.text('PNG'), findsOneWidget); // заголовок AppBar
    expect(find.textContaining('альфа-канал'), findsOneWidget);

    // стрелка "назад" в AppBar возвращает на основной экран
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(DetailPage), findsNothing);
    expect(find.byType(ImageFormatsPage), findsOneWidget);
  });

  testWidgets('Home: wide screen shows cards in 2 columns',
      (WidgetTester tester) async {
    setScreenSize(tester, const Size(800, 1400));
    await tester.pumpWidget(app(Routes.home));
    await tester.pumpAndSettle();

    expect(find.byType(GridView), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(6));

    // JPEG и PNG стоят в одной строке
    final jpeg = tester.getTopLeft(find.widgetWithText(Card, 'JPEG'));
    final png = tester.getTopLeft(find.widgetWithText(Card, 'PNG'));
    expect(png.dy, jpeg.dy);
    expect(png.dx, greaterThan(jpeg.dx));
  });

  testWidgets('After splash login rejects empty fields',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);

    await tester.tap(find.text('Войти'));
    await tester.pump();
    expect(find.text('Поле не может быть пустым'), findsNWidgets(2));
  });

  testWidgets('Login validates email and password format',
      (WidgetTester tester) async {
    await tester.pumpWidget(app(Routes.login));

    await tester.enterText(field('Email'), 'ivan@mail');
    await tester.enterText(field('Пароль'), 'abc123');
    await tester.tap(find.text('Войти'));
    await tester.pump();
    expect(find.textContaining('корректный email'), findsOneWidget);
    expect(find.textContaining('хотя бы один символ'), findsOneWidget);

    // Корректные данные - переход на основной экран с заменой
    await tester.enterText(field('Email'), 'ivan@mail.ru');
    await tester.enterText(field('Пароль'), 'abc_123');
    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();
    expect(find.byType(ImageFormatsPage), findsOneWidget);
    expect(find.byType(LoginPage), findsNothing);
  });

  testWidgets('Password eye icon toggles hidden text',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    bool obscured() => tester
        .widget<EditableText>(
          find.descendant(
            of: field('Пароль'),
            matching: find.byType(EditableText),
          ),
        )
        .obscureText;

    expect(obscured(), isTrue);
    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();
    expect(obscured(), isFalse);
  });

  testWidgets('Next on keyboard moves focus to the next field',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterPage()));

    bool hasFocus(String hint) => tester
        .widget<EditableText>(
          find.descendant(of: field(hint), matching: find.byType(EditableText)),
        )
        .focusNode
        .hasFocus;

    await tester.tap(field('ФИО'));
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pump();
    expect(hasFocus('Email'), isTrue);

    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pump();
    expect(hasFocus('Пароль'), isTrue);

    // кнопка-глаз пропускается, фокус уходит сразу в "Повторите пароль"
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pump();
    expect(hasFocus('Повторите пароль'), isTrue);

    // "Готово" в последнем поле отправляет форму (поля пустые - ошибки)
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(find.text('Поле не может быть пустым'), findsNWidgets(4));
  });

  testWidgets('Register checks fields and returns to login on success',
      (WidgetTester tester) async {
    await tester.pumpWidget(app(Routes.login));
    await tester.tap(find.text('Зарегистрируйтесь'));
    await tester.pumpAndSettle();

    await tester.enterText(field('ФИО'), 'Иван123');
    await tester.enterText(field('Email'), 'ivan@mail.ru');
    await tester.enterText(field('Пароль'), 'abc+123');
    await tester.enterText(field('Повторите пароль'), 'abc+124');
    await tester.tap(find.text('Зарегистрироваться'));
    await tester.pump();
    expect(
      find.text('Имя должно содержать только буквы и пробелы'),
      findsOneWidget,
    );
    expect(find.text('Пароли не совпадают'), findsOneWidget);

    await tester.enterText(field('ФИО'), 'Иванов Иван Иванович');
    await tester.enterText(field('Повторите пароль'), 'abc+123');
    await tester.tap(find.text('Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterPage), findsNothing);
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('Login and register screens link to each other',
      (WidgetTester tester) async {
    await tester.pumpWidget(app(Routes.login));

    await tester.tap(find.text('Зарегистрируйтесь'));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterPage), findsOneWidget);

    await tester.tap(find.text('Войдите'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(RegisterPage), findsNothing);
  });

  testWidgets('NavigationBar switches between home and profile',
      (WidgetTester tester) async {
    await tester.pumpWidget(app(Routes.home));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline).last);
    await tester.pumpAndSettle();
    expect(find.byType(ProfilePage), findsOneWidget);
    // профиль открыт поверх основного экрана, назад - возврат на него
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    expect(navigator.canPop(), isTrue);
    expect(find.text('test123@mail.ru'), findsOneWidget);

    await tester.enterText(field('Пароль'), 'qwe-42');
    await tester.enterText(field('Повторите пароль'), 'qwe-42');
    await tester.ensureVisible(find.text('Сохранить'));
    await tester.tap(find.text('Сохранить'));
    await tester.pump();
    expect(find.text('Изменения сохранены'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.home_outlined));
    await tester.pumpAndSettle();
    expect(find.byType(ImageFormatsPage), findsOneWidget);
    expect(find.byType(ProfilePage), findsNothing);
  });

  testWidgets('Detail page NavigationBar opens profile',
      (WidgetTester tester) async {
    await tester.pumpWidget(app(Routes.home));
    await tester.pumpAndSettle();

    final gifCard = find.widgetWithText(Card, 'GIF');
    await tester.ensureVisible(gifCard);
    await tester.tap(gifCard);
    await tester.pumpAndSettle();
    expect(find.byType(DetailPage), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.byType(ProfilePage), findsOneWidget);
    expect(find.byType(DetailPage), findsNothing);

    // стрелка в заголовке профиля ведет на основной экран
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();
    expect(find.byType(ImageFormatsPage), findsOneWidget);
  });
}
